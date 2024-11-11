import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';

class QRScreen extends StatelessWidget {
  const QRScreen({super.key}); // Remove nextStep

  @override
  Widget build(BuildContext context) {
    final controller = UserController.instance;

    return Obx(() {
      return Scaffold(
        body: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  height: MediaQuery.of(context).size.height - 400,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      QrImageView(
                        data: controller.user.value.id,
                        size: 200,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      const Text(
                        'Please scan the QR at the boom Gate to open it',
                      )
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
