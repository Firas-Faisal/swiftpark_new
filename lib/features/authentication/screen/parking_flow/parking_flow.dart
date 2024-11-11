import 'package:easy_stepper/easy_stepper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/appbar/appbar.dart';
import 'package:swiftpark_new/features/authentication/screen/parking_flow/controller/parking_flow_controller.dart';

class ParkingFlowScreen extends StatelessWidget {
  const ParkingFlowScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ParkingFlowController controller = Get.put(ParkingFlowController());

    return Scaffold(
      appBar: const SwiftAppBar(
        title: Text("Parking Flow"),
        showBackArrow: true,
      ),
      body: Column(
        children: [
          Obx(
            () => EasyStepper(
              activeStep: controller.currentStep.value,
              steps: const [
                EasyStep(icon: Icon(Icons.qr_code, size: 20), title: "Scan QR"),
                EasyStep(
                    icon: Icon(Icons.timer, size: 20), title: "Parking Time"),
                EasyStep(
                    icon: Icon(Icons.check_circle, size: 20), title: "Exit"),
              ],
              stepRadius: 20,
              internalPadding: 15,
              activeStepBackgroundColor: const Color(0xFF007B83),
              activeStepTextColor: Colors.black,
              unreachedStepTextColor: const Color(0xFF9E9E9E),
              finishedStepTextColor: const Color(0xFF2A9D8F),
              showTitle: true,
            ),
          ),
          Expanded(
            child: Obx(() => controller.screens[controller.currentStep.value]),
          ),
        ],
      ),
    );
  }
}
