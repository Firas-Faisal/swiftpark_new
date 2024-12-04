import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:swiftpark_new/data/repositories.authentication/user/user_repository.dart';
import 'package:swiftpark_new/data/services/firebase_auth_services.dart';
import 'package:swiftpark_new/features/authentication/screen/login/login.dart';
import 'package:swiftpark_new/features/authentication/screen/onboarding/onboarding.dart';
import 'package:swiftpark_new/features/authentication/screen/signup/verify_email.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/navigation_menu.dart';
import 'package:swiftpark_new/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:swiftpark_new/utils/exceptions/firebase_exceptions.dart';
import 'package:swiftpark_new/utils/exceptions/format_exceptions.dart';
import 'package:swiftpark_new/utils/exceptions/platform_exceptions.dart';

class AuthenticationRepository extends GetxController {
  static AuthenticationRepository get instance => Get.find();

  // Instance variables for storage and authentication
  final GetStorage deviceStorage = GetStorage();
  final FirebaseAuthService _authService = Get.put(FirebaseAuthService());

  // Getter to access the current authenticated user
  User? get authUser => _authService.getCurrentUser();

  @override
  void onReady() {
    super.onReady();
    FlutterNativeSplash.remove(); // Remove the native splash screen
    screenRedirect(); // Determine the screen to redirect
  }

  /// Determines which screen to navigate to based on the user's authentication status
  void screenRedirect() async {
    final user = _authService.getCurrentUser();
    if (user != null && await _authService.isEmailVerified()) {
      Get.offAll(() => const NavigationMenu());
    } else if (user != null && !await _authService.isEmailVerified()) {
      Get.offAll(() => VerifyEmailScreen(email: user.email));
    } else {
      deviceStorage.writeIfNull('IsFirstTime', true);
      final isFirstTime = deviceStorage.read('IsFirstTime') as bool?;
      isFirstTime == true
          ? Get.offAll(() => const OnBoardingScreen())
          : Get.offAll(() => const LoginScreen());
    }
  }

  /// Sign in using email and password
  Future<UserCredential> logInWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _authService.signInWithEmailAndPassword(email, password);
    } on FirebaseAuthException catch (e) {
      _logError('FirebaseAuthException', e); // Log error
      throw SwiftFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      _logError('FirebaseException', e);
      throw SwiftFirebaseException(e.code).message;
    } on FormatException {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      _logError('PlatformException', e);
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      _logError('Unknown login error', e);
      throw 'Something went wrong. Please try again'; // More user-friendly message
    }
  }

  /// Register using email and password
  Future<UserCredential> registerWithEmailAndPassword(
      String email, String password) async {
    try {
      return await _authService.createUserWithEmailAndPassword(email, password);
    } on FirebaseAuthException catch (e) {
      _logError('FirebaseAuthException', e);
      throw SwiftFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      _logError('FirebaseException', e);
      throw SwiftFirebaseException(e.code).message;
    } on FormatException {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      _logError('PlatformException', e);
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      _logError('Unknown registration error', e);
      throw 'Something went wrong. Please try again';
    }
  }

  /// Send email verification
  Future<void> sendEmailVerification() async {
    try {
      await _authService.sendEmailVerification();
    } on FirebaseAuthException catch (e) {
      _logError('FirebaseAuthException', e);
      throw SwiftFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      _logError('FirebaseException', e);
      throw SwiftFirebaseException(e.code).message;
    } on FormatException {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      _logError('PlatformException', e);
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      _logError('Unknown email verification error', e);
      throw 'Something went wrong. Please try again';
    }
  }

  /// Reset password
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _authService.sendPasswordResetEmail(email);
    } on FirebaseAuthException catch (e) {
      _logError('FirebaseAuthException', e);
      throw SwiftFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      _logError('FirebaseException', e);
      throw SwiftFirebaseException(e.code).message;
    } on FormatException {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      _logError('PlatformException', e);
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      _logError('Unknown password reset error', e);
      throw 'Something went wrong. Please try again';
    }
  }

  /// Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? userAccount = await GoogleSignIn().signIn();
      final GoogleSignInAuthentication? googleAuth =
          await userAccount?.authentication;
      final credentials = GoogleAuthProvider.credential(
        accessToken: googleAuth?.accessToken,
        idToken: googleAuth?.idToken,
      );
      return await _authService.signInWithCredential(credentials);
    } on FirebaseAuthException catch (e) {
      _logError('FirebaseAuthException', e);
      throw SwiftFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      _logError('FirebaseException', e);
      throw SwiftFirebaseException(e.code).message;
    } on FormatException {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      _logError('PlatformException', e);
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      _logError('Unknown error during Google sign-in', e);
      return null;
    }
  }

  /// Re-authenticate user
  Future<void> reAuthenticateWithEmailAndPassword(
      String email, String password) async {
    try {
      AuthCredential credential =
          EmailAuthProvider.credential(email: email, password: password);
      await _authService
          .getCurrentUser()!
          .reauthenticateWithCredential(credential);
    } on FirebaseAuthException catch (e) {
      _logError('FirebaseAuthException', e);
      throw SwiftFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      _logError('FirebaseException', e);
      throw SwiftFirebaseException(e.code).message;
    } on FormatException {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      _logError('PlatformException', e);
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      _logError('Unknown re-authentication error', e);
      throw 'Something went wrong. Please try again';
    }
  }

  Future<void> logout() async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;

      if (userId != null) {
        // Remove user from the active user list
        await UserController.instance.removeUserFromActiveList(userId);
      }

      // Sign out from Google (if signed in with Google)
      await GoogleSignIn().signOut();

      // Sign out from Firebase Authentication
      await _authService.signOut();

      // Redirect to login screen
      Get.offAll(() => const LoginScreen());
    } catch (e) {
      _logError('Logout error', e);
      throw 'Failed to logout. Please try again';
    }
  }

  /// Delete user account
  Future<void> deleteAccount() async {
    try {
      await UserRepository.instance
          .removeUserRecord(_authService.getCurrentUser()!.uid);
      await _authService.getCurrentUser()?.delete();
      Get.delete<UserController>();
      Get.put(UserController());
    } on FirebaseAuthException catch (e) {
      _logError('FirebaseAuthException', e);
      throw SwiftFirebaseAuthException(e.code).message;
    } on FirebaseException catch (e) {
      _logError('FirebaseException', e);
      throw SwiftFirebaseException(e.code).message;
    } on FormatException {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      _logError('PlatformException', e);
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      _logError('Unknown delete account error', e);
      throw 'Something went wrong. Please try again';
    }
  }

  void _logError(String errorType, Object error) {
    debugPrint('$errorType: $error');
    FirebaseCrashlytics.instance.recordError(error, null);
    // Optionally, you can print the stack trace if available
    if (error is Error) {
      debugPrint(error.stackTrace.toString());
    }
  }
}
