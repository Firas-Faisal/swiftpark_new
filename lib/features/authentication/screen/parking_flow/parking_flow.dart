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
          Obx(() => EasyStepper(
                activeStep: controller.currentStep.value,
                steps: const [
                  EasyStep(
                      icon: Icon(Icons.qr_code, size: 20), title: "Scan QR"),
                  EasyStep(
                      icon: Icon(Icons.timer, size: 20), title: "Parking Time"),
                  EasyStep(
                      icon: Icon(Icons.check_circle, size: 20),
                      title: "Success"),
                ],
                stepRadius: 20,
                internalPadding: 4,
                activeStepBackgroundColor: Colors.blueAccent,
                activeStepTextColor: Colors.white,
                unreachedStepTextColor: Colors.grey,
                finishedStepTextColor: Colors.green,
                showTitle: true,
              )),
          Expanded(
            child: Obx(() => controller.screens[controller.currentStep.value]),
          ),
        ],
      ),
    );
  }
}
