import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:swiftpark_new/common/widget/loader/loaders.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/data/repositories.authentication/user/user_repository.dart';
import 'package:swiftpark_new/features/authentication/popups/full_screen_loader.dart';
import 'package:swiftpark_new/features/authentication/screen/login/login.dart';
import 'package:swiftpark_new/features/personalization/models/user_model.dart';
import 'package:swiftpark_new/utils/constants/enums.dart';
import 'package:swiftpark_new/utils/constants/image_strings.dart';
import 'package:swiftpark_new/utils/helpers/network_manager.dart';

import '../../../utils/constants/sizes.dart';

class UserController extends GetxController {
  static UserController get instance => Get.find();

  final profileloading = false.obs;
  Rx<UserModel> user = UserModel.empty().obs;

  final qrScanned = false.obs; // Track QR scan state

  final hidePassword = false.obs;
  var elapsedTime = 0.obs;
  var amountDue = 0.0.obs;
  final imageUploading = false.obs;
  final verifyEmail = TextEditingController();
  final verifyPassword = TextEditingController();
  final userRepository = Get.put(UserRepository());
  GlobalKey<FormState> reAuthFormKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    fetchUserRecord();
  }

  Future<String?> fetchTransactionId() async {
    try {
      final docSnapshot = await FirebaseFirestore.instance
          .collection('Users')
          .doc(user.value.id)
          .get();

      if (docSnapshot.exists) {
        return docSnapshot.data()?['TransactionId'];
      } else {
        return null;
      }
    } catch (e) {
      if (kDebugMode) {
        print("Error fetching TransactionId: $e");
      }
      return null;
    }
  }

  ///Fetch User Record
  Future<void> fetchUserRecord() async {
    try {
      profileloading.value = true;
      final user = await userRepository.fetchUserDetails();
      this.user(user);
    } catch (e) {
      user(UserModel.empty());
    } finally {
      profileloading.value = false;
    }
  }

  // Save user Record from any registration form
  Future<void> saveUserRecord(UserCredential? userCredentials) async {
    try {
      await fetchUserRecord();
      if (user.value.id.isEmpty && userCredentials != null) {
        final nameParts =
            UserModel.nameParts(userCredentials.user!.displayName ?? '');
        final username =
            UserModel.generateUsername(userCredentials.user!.displayName ?? '');

        final userData = UserModel(
          id: userCredentials.user!.uid,
          firstname: nameParts[0],
          lastname: nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '',
          email: userCredentials.user!.email ?? '',
          username: username,
          phoneNumber: userCredentials.user!.phoneNumber ?? '',
          plateNumber: '',
          profilePicture: userCredentials.user!.photoURL ?? '',
          sessionStage: SessionStage.outside,
          validated: false,
        );

        await userRepository.saveUserRecord(userData);
      }
    } catch (e) {
      SwiftLoaders.warningSnackBar(
          title: 'Data not saved',
          message: 'Something went wrong while saving your information.');
    }
  }

  // Delete User Record
  void deleteAccountWarningPopUp() {
    Get.defaultDialog(
      contentPadding: const EdgeInsets.all(SwiftSizes.md),
      title: 'Delete Account',
      middleText:
          'Are you sure you want to delete your account? This action cannot be undone and all your data will be lost.',
      confirm: ElevatedButton(
        onPressed: () async => deleteUserAccount(),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          side: const BorderSide(color: Colors.red),
        ),
        child: const Padding(
          padding: EdgeInsets.symmetric(
            horizontal: SwiftSizes.lg,
          ),
          child: Text('Delete'),
        ),
      ),
      cancel: OutlinedButton(
        onPressed: () => Navigator.of(Get.overlayContext!).pop(),
        child: const Text('Cancel'),
      ),
    );
  }

  // Delete User Account
  void deleteUserAccount() async {
    try {
      SwiftFullScreenLoader.openLoadingDialog(
          'We are deleting your account...', SwiftImages.docerAnimation);

      // First re-authenticate user
      final auth = AuthenticationRepository.instance;
      final provider =
          auth.authUser!.providerData.map((e) => e.providerId).first;
      if (provider.isNotEmpty) {
        // Re-verify Auth email
        if (provider == 'google.com') {
          await auth.signInWithGoogle();
          await auth.deleteAccount();
          SwiftFullScreenLoader.stopLoading();
          Get.offAll(() => const LoginScreen());
        } else if (provider == 'password') {
          await auth.deleteAccount();
          SwiftFullScreenLoader.stopLoading();
          Get.offAll(() => const LoginScreen());
        }
      }
    } catch (e) {
      SwiftFullScreenLoader.stopLoading();
      SwiftLoaders.warningSnackBar(title: 'Error', message: e.toString());
    }
  }

  // Re-Authenticate before deleting account
  Future<void> reAuthenticateEmailAndPasswordUser() async {
    try {
      SwiftFullScreenLoader.openLoadingDialog(
          'Re-authenticating your account...', SwiftImages.docerAnimation);

      // Check internet
      final isConnected = await NetworkManager.instance.isConnected();
      if (!isConnected) {
        SwiftFullScreenLoader.stopLoading();
        SwiftLoaders.warningSnackBar(
            title: 'No Internet Connection',
            message: 'Please check your internet connection and try again');
        return;
      }

      // Validate form
      if (reAuthFormKey.currentState!.validate()) {
        SwiftFullScreenLoader.stopLoading();
        return;
      }

      await AuthenticationRepository.instance
          .reAuthenticateWithEmailAndPassword(
              verifyEmail.text.trim(), verifyPassword.text.trim());
      await AuthenticationRepository.instance.deleteAccount();
      SwiftFullScreenLoader.stopLoading();
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      SwiftFullScreenLoader.stopLoading();
      SwiftLoaders.warningSnackBar(title: 'Error', message: e.toString());
    }
  }

  Future<void> uploadUserProfilePicture() async {
    try {
      final image = await ImagePicker().pickImage(
          source: ImageSource.gallery,
          imageQuality: 70,
          maxHeight: 512,
          maxWidth: 512);
      if (image != null) {
        imageUploading.value = true;
        // Upload Image
        final imageUrl =
            await userRepository.uploadImage('Users/Images/Profile/', image);

        // Update User Image Record
        Map<String, dynamic> json = {
          'ProfilePicture': imageUrl,
        };
        await userRepository.updateSingleField(json);

        user.value.profilePicture = imageUrl;
        user.refresh();
        SwiftLoaders.successSnackBar(
            title: 'Congratulations',
            message: 'Your profile picture has been updated successfully');
      }
    } catch (e) {
      if (e is FirebaseAuthException) {
        if (kDebugMode) {
          print('Firebase Auth Error: ${e.code}');
        }
      }
      SwiftLoaders.warningSnackBar(
          title: 'Error',
          message: 'Something went wrong while saving your information.');
    } finally {
      imageUploading.value = false;
    }
  }

  // New method to listen for validation changes
  // void listenForValidationChanges(String uid) {
  //   FirebaseFirestore.instance.collection('Users').doc(uid).snapshots().listen(
  //     (DocumentSnapshot snapshot) {
  //       if (snapshot.exists && snapshot['validated'] == true) {
  //         // Mark QR code as scanned
  //         qrScanned.value = true;
  //         // Navigate to the Parking Time Page only if validated
  //         Get.off(() => const ParkingTimeScreen());
  //       }
  //     },
  //   );
  // }

  Future<void> enterParking() async => await _updateSessionStage('enter');
  Future<void> insideParking() async => await _updateSessionStage('inside');
  Future<void> checkoutAndPay() async => await _updateSessionStage('paid');
  Future<void> exitParking() async => await _updateSessionStage('outside');

  Future<void> _updateSessionStage(String newStage) async {
    user.value.sessionStage = newStage as SessionStage;
    user.value.lastSessionUpdate = Timestamp.now();
    await userRepository.updateSingleField({
      'SessionStage': newStage,
      'LastSessionUpdate': user.value.lastSessionUpdate,
    });
    user.refresh();
  }

  Future<void> applyPenaltyIfNeeded() async {
    if (user.value.sessionStage == 'paid') {
      final currentTime = DateTime.now();
      final lastUpdate = user.value.lastSessionUpdate?.toDate();
      if (lastUpdate != null &&
          currentTime.difference(lastUpdate).inMinutes > 15) {
        await _updateSessionStage('penalty');
        SwiftLoaders.warningSnackBar(
          title: 'Penalty Applied',
          message: 'You did not exit within the allowed time.',
        );
      }
    }
  }

  // Update session state
  Future<void> updateSessionStage(String newStage) async {
    user.value.sessionStage = newStage as SessionStage;
    user.value.lastSessionUpdate = Timestamp.now();
    await userRepository.updateSingleField({
      'SessionStage': newStage,
    });
    user.refresh();
  }

  // Start the parking session and set entry time
  void startParkingSession() async {
    await updateSessionStage('enter');
    await userRepository.updateSingleField({
      'lastEntryTime': FieldValue.serverTimestamp(),
    });
  }

  // Listen for session state changes in Firestore
  void listenToSessionChanges() {
    FirebaseFirestore.instance
        .collection('users')
        .doc(user.value.id)
        .snapshots()
        .listen((snapshot) {
      final data = snapshot.data();
      if (data != null) {
        user.value.sessionStage = data['sessionStage'] ?? 'outside';
        elapsedTime.value = data['elapsedTime'] ?? 0;
        amountDue.value = data['amountDue'] ?? 0.0;
        user.refresh();
      }
    });
  }

  // Calculate elapsed time for the session
  Future<void> calculateElapsedTime() async {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.value.id)
        .get();
    final entryTime = doc['lastEntryTime'].toDate();
    final currentTime = DateTime.now();
    final diffMinutes = currentTime.difference(entryTime).inMinutes;
    elapsedTime.value = diffMinutes;
    await userRepository.updateSingleField({
      'elapsedTime': diffMinutes,
    });
  }

  // Apply a penalty if necessary
  Future<void> applyPenalty() async {
    const penaltyAmount = 50.0;
    await userRepository.updateSingleField({
      'sessionStage': 'penalty',
      'amountDue': penaltyAmount,
    });
    amountDue.value = penaltyAmount;
  }

  // Combine the elapsed time methods
  Future<void> calculateAndStoreElapsedTime() async {
    final doc = await FirebaseFirestore.instance
        .collection('Users')
        .doc(user.value.id)
        .get();
    final entryTime = doc['lastEntryTime']?.toDate();
    if (entryTime != null) {
      final currentTime = DateTime.now();
      final diffMinutes = currentTime.difference(entryTime).inMinutes;
      elapsedTime.value = diffMinutes;

      await userRepository.updateSingleField({
        'elapsedTime': diffMinutes,
      });
    }
  }
}
