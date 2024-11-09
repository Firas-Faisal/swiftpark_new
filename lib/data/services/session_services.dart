import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/data/repositories.authentication/user/user_repository.dart';
import 'package:swiftpark_new/features/personalization/models/user_model.dart';
import 'package:swiftpark_new/utils/constants/enums.dart';


class SessionService {
  final UserRepository _userRepository = Get.find<UserRepository>();

  Future<void> updateSessionStage(String userId, SessionStage newStage) async {
    final timestamp = Timestamp.now();
    await _userRepository.updateSingleField({
      'SessionStage': newStage.name,
      'LastSessionUpdate': timestamp,
    });
  }

  Future<void> applyPenaltyIfNeeded(String userId, Timestamp lastUpdate) async {
    final currentTime = DateTime.now();
    final updateTime = lastUpdate.toDate();
    if (currentTime.difference(updateTime).inMinutes > 15) {
      await _userRepository.updateSingleField({
        'SessionStage': 'penalty',
        'amountDue': 50.0,
      });
    }
  }

  Stream<UserModel> listenToSessionChanges(String userId) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .snapshots()
        .map((snapshot) => UserModel.fromMap(snapshot.data()!));
  }
}
