import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:image_picker/image_picker.dart';
import 'package:swiftpark_new/data/repositories.authentication/authentication/authentication_repositories.dart';
import 'package:swiftpark_new/utils/exceptions/firebase_auth_exceptions.dart';
import 'package:swiftpark_new/utils/exceptions/format_exceptions.dart';
import 'package:swiftpark_new/utils/exceptions/platform_exceptions.dart';

import '../../../features/personalization/models/user_model.dart';

class UserRepository extends GetxController {
  static UserRepository get instance => Get.find();

  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Function to save user data in Firebase
  Future<void> saveUserRecord(UserModel user) async {
    try {
      await _db.collection('Users').doc(user.id).set(user.toJson());
    } catch (e) {
      _handleError(e);
    }
  }

  // Error handler
  void _handleError(dynamic e) {
    if (e is FirebaseException) {
      throw SwiftFirebaseAuthException(e.code).message;
    } else if (e is PlatformException) {
      throw SwiftPlatformException(e.code).message;
    } else if (e is String) {
      throw e;
    } else {
      throw 'An unexpected error occurred. Please try again later.';
    }
  }

  // Fetch elapsed time from Firebase
  Future<int> fetchElapsedTime(String userId) async {
    try {
      final doc = await _db.collection('Users').doc(userId).get();
      return doc.data()?['ElapsedTime'] ?? 0;
    } catch (e) {
      _handleError(e);
    }
    return 0;
  }

  // Update elapsed time in Firebase
  Future<void> updateElapsedTime(String userId, int elapsedTime) async {
    try {
      await _db.collection('Users').doc(userId).update({
        'ElapsedTime': elapsedTime,
        'LastSessionUpdate': Timestamp.now(),
      });
    } catch (e) {
      _handleError(e);
    }
  }

  // Function to get user data from Firebase based on user ID
  // Future<UserModel> fetchUserDetails() async {
  //   try {
  //     final documentSnapshot = await _db
  //         .collection('Users')
  //         .doc(AuthenticationRepository.instance.authUser?.uid)
  //         .get();
  //     if (documentSnapshot.exists) {
  //       return UserModel.fromSnapshot(documentSnapshot);
  //     } else {
  //       return UserModel
  //           .empty(); // or handle the case where the user is not found
  //     }
  //   } on FirebaseException catch (e) {
  //     throw SwiftFirebaseAuthException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const SwiftFormatException();
  //   } on PlatformException catch (e) {
  //     throw SwiftPlatformException(e.code).message;
  //   } catch (e) {
  //     throw 'An error occurred. Please try again later';
  //   }
  // }
  Future<UserModel> fetchUserDetails() async {
    try {
      final doc = await _db
          .collection('Users')
          .doc(AuthenticationRepository.instance.authUser?.uid)
          .get();
      if (doc.exists) {
        return UserModel.fromSnapshot(doc);
      }
      throw "User not found";
    } catch (e) {
      _handleError(e);
    }
    return UserModel.empty();
  }

  // Function to update user data in Firebase
  // Future<void> updateUserDetails(UserModel updatedUser) async {
  //   try {
  //     await _db
  //         .collection('Users')
  //         .doc(updatedUser.id)
  //         .update(updatedUser.toJson());
  //   } on FirebaseException catch (e) {
  //     throw SwiftFirebaseAuthException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const SwiftFormatException();
  //   } on PlatformException catch (e) {
  //     throw SwiftPlatformException(e.code).message;
  //   } catch (e) {
  //     throw 'An error occurred. Please try again later';
  //   }
  // }
  Future<void> updateUserDetails(UserModel updatedUser) async {
    try {
      await _db
          .collection('Users')
          .doc(updatedUser.id)
          .update(updatedUser.toJson());
    } catch (e) {
      _handleError(e);
    }
  }

  //Update any field in specific Users Collection
  // Future<void> updateSingleField(Map<String, dynamic> json) async {
  //   try {
  //     await _db
  //         .collection('Users')
  //         .doc(AuthenticationRepository.instance.authUser?.uid)
  //         .update(json);
  //   } on FirebaseException catch (e) {
  //     throw SwiftFirebaseAuthException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const SwiftFormatException();
  //   } on PlatformException catch (e) {
  //     throw SwiftPlatformException(e.code).message;
  //   } catch (e) {
  //     throw 'An error occurred. Please try again later';
  //   }
  // }
  Future<void> updateSingleField(Map<String, dynamic> updates) async {
    try {
      final userId = AuthenticationRepository.instance.authUser?.uid;
      if (userId == null) throw "User is not authenticated";
      await _db.collection('Users').doc(userId).update(updates);
    } catch (e) {
      _handleError(e);
    }
  }

  //Function to remove user data from Firebase
  // Future<void> removeUserRecord(String userId) async {
  //   try {
  //     await _db.collection('Users').doc(userId).delete();
  //   } on FirebaseException catch (e) {
  //     throw SwiftFirebaseAuthException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const SwiftFormatException();
  //   } on PlatformException catch (e) {
  //     throw SwiftPlatformException(e.code).message;
  //   } catch (e) {
  //     throw 'An error occurred. Please try again later';
  //   }
  // }
  Future<void> removeUserRecord(String userId) async {
    try {
      await _db.collection('Users').doc(userId).delete();
    } catch (e) {
      _handleError(e);
    }
  }

  // //Upload any Image
  // Future<String> uploadImage(String path, XFile image) async {
  //   try {
  //     final ref = FirebaseStorage.instance.ref().child(path).child(image.name);
  //     await ref.putFile(File(image.path));
  //     final url = await ref.getDownloadURL();
  //     return url;
  //   } on FirebaseException catch (e) {
  //     throw SwiftFirebaseAuthException(e.code).message;
  //   } on FormatException catch (_) {
  //     throw const SwiftFormatException();
  //   } on PlatformException catch (e) {
  //     throw SwiftPlatformException(e.code).message;
  //   } catch (e) {
  //     throw 'An error occurred. Please try again later';
  //   }
  // }
  Future<String> uploadImage(String path, XFile image) async {
    try {
      final ref = FirebaseStorage.instance.ref().child(path).child(image.name);
      await ref.putFile(File(image.path));
      return await ref.getDownloadURL();
    } catch (e) {
      _handleError(e);
    }
    return '';
  }

  // Method to update elapsed time securely in Firebase
  Future<void> updateElapsedTimeInFirebase(
      String userId, int elapsedTime) async {
    try {
      await _db.collection('Users').doc(userId).update({
        'ElapsedTime': elapsedTime,
        'LastSessionUpdate': Timestamp.now(),
      });
    } on FirebaseException catch (e) {
      throw SwiftFirebaseAuthException(e.code).message;
    } on FormatException catch (_) {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      throw 'An error occurred. Please try again later';
    }
  }

  // Method to fetch elapsed time from Firebase
  Future<int> getElapsedTimeFromFirebase(String userId) async {
    try {
      final doc = await _db.collection('Users').doc(userId).get();
      return doc.data()?['ElapsedTime'] ?? 0;
    } on FirebaseException catch (e) {
      throw SwiftFirebaseAuthException(e.code).message;
    } on FormatException catch (_) {
      throw const SwiftFormatException();
    } on PlatformException catch (e) {
      throw SwiftPlatformException(e.code).message;
    } catch (e) {
      throw 'An error occurred. Please try again later';
    }
  }
}
