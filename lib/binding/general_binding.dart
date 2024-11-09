import 'package:get/get.dart';
import 'package:swiftpark_new/features/authentication/screen/parking_time/service/parking_time_service.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/utils/helpers/network_manager.dart';

class GeneralBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ParkingTimerService());
    Get.put(NetworkManager());
    Get.put(UserController());
  }
}
