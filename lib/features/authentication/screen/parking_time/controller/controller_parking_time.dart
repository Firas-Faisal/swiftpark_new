import 'package:logger/logger.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/features/authentication/screen/parking_time/service/parking_time_service.dart';
import 'package:swiftpark_new/features/authentication/screen/toyyibpay_service/toyyibpay_service.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';

import 'package:url_launcher/url_launcher.dart'; // Import the updated package

class ParkingTimeController extends GetxController {
  final ParkingTimerService timerService = Get.find<ParkingTimerService>();
  final ToyyibPayService toyyibPayService = ToyyibPayService();
  final controller =
      UserController.instance; // Get the instance of UserController

  // Initialize logger
  final Logger logger = Logger();

  Future<void> initiatePayment() async {
    try {
      // Get the current payment amount
      double paymentAmount = timerService.calculateCurrentPayment();

      // Generate the ToyyibPay bill with a valid return URL (redirect after payment)
      final paymentUrl = await toyyibPayService.createBill(
        amount: paymentAmount,
        billName: 'SwiftPark Parking Fee',
        description: 'Parking fee for ${controller.user.value.fullName}',
        customerName: controller.user.value.fullName,
        customerEmail: controller.user.value.email,
        customerPhone: '0109182039', // Add phone if needed
        returnUrl:
            'swiftpark://payment-success', // Use a valid deep link for redirection
      );

      bool paymentUrlChecker(Uri paymentUri) {
        if (paymentUri.scheme == 'https' || paymentUri.scheme == 'http') {
          logger.i('Payment URL is valid');
          return true;
        } else {
          return false;
        }
      }

      if (paymentUrl != null && paymentUrl.isNotEmpty) {
        final Uri paymentUri = Uri.parse(paymentUrl);
        logger.d('paymentUri final : $paymentUri');

        // Open payment URL if possible
        if (paymentUrlChecker(paymentUri)) {
          final result = await launchUrl(paymentUri); // Launch the payment URL
          logger.d('LaunchURL result : $result');
        } else {
          Get.snackbar("Error", "Unable to open payment page.");
          logger.e("Failed to launch payment URL: $paymentUri");
        }
      } else {
        Get.snackbar("Error", "Failed to create bill. Please try again.");
        logger.e("Failed to create bill: Payment URL is null or empty");
      }
    } catch (e) {
      Get.snackbar("Error", "An unexpected error occurred: ${e.toString()}");
      logger.e("Error occurred during payment initiation: ${e.toString()}");
    }
  }
}
