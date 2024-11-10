import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:swiftpark_new/features/authentication/screen/parking_time/controller/controller_parking_time.dart';
import 'package:swiftpark_new/features/authentication/screen/parking_time/widget/container_parking_time.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';

class ParkingTimeScreen extends StatelessWidget {
  const ParkingTimeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ParkingTimeController controller = Get.put(ParkingTimeController());

    return Scaffold(
      body: Stack(
        children: [
          // Main content
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 80), // Space from top

                Center(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          'Elapsed Time',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),

                        // Display elapsed time directly without shimmer effect
                        Obx(() {
                          return ContainerParkingTime(
                            text: controller.timerService.formattedTime.value ==
                                    '0 hours 0 minutes'
                                ? controller.timerService.formattedTime.value
                                : controller.timerService.formattedTime.value,
                            textStyle: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple[50],
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                          );
                        }),

                        const SizedBox(height: 20),

                        const Text(
                          'Current Payment',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),

                        // Display payment amount directly without shimmer effect
                        Obx(() {
                          return ContainerParkingTime(
                            text: controller.timerService.paymentAmount.value ==
                                    'RM 0.00'
                                ? controller.timerService.paymentAmount.value
                                : controller.timerService.paymentAmount.value,
                            textStyle: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple[50],
                              borderRadius: BorderRadius.circular(15),
                              boxShadow: const [
                                BoxShadow(
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                          );
                        }),

                        const SizedBox(height: 30),

                        // Pay button with enhanced style
                        SizedBox(
                          width: 200,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              controller.initiatePayment();
                            },
                            icon: const Icon(Icons.payment),
                            label: const Text('Pay'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: SwiftColors.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              textStyle: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
