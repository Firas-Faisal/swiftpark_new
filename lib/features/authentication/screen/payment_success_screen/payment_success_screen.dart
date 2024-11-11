import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';

class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = UserController.instance;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              height: MediaQuery.of(context).size.height - 400,
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    QrImageView(
                      data: userController.user.value.id,
                      size: 200,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Text(
                      'To exit the parking lot, please scan the QR code at the boom gate',
                    ),
                  ],
                ),

                // Text(
                //   'Transaction ID: ${snapshot.data}',
                //   style: const TextStyle(
                //       fontSize: 20, fontWeight: FontWeight.bold),
                // ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
