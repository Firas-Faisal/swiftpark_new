import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:swiftpark_new/common/styles/primary_header_container.dart';
import 'package:swiftpark_new/features/authentication/controller/parking/controller_parking.dart';
import 'package:swiftpark_new/features/authentication/screen/home/widget/shimmer_effect.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';
import 'package:swiftpark_new/utils/constants/colors.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(UserController());
    final ParkingController parkingController = Get.put(ParkingController());

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header with image
            SwiftPrimaryHeaderContainer(
              child: Stack(
                children: [
                  // Background image
                  Positioned.fill(
                    child: Image.asset(
                      'assets/image/parking1.webp', // Replace with your image asset path
                      fit: BoxFit.cover,
                    ),
                  ),
                  // Content over the image
                  Padding(
                    padding: const EdgeInsets.all(
                        16.0), // Adjust padding as necessary
                    child: Column(
                      children: [
                        const SizedBox(height: SwiftSizes.spaceBtwSections / 2),
                        Text(
                          'SwiftPark',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.lobster(
                            fontSize: 29, // Adjust the font size as needed
                            fontWeight: FontWeight.bold,
                            color: SwiftColors.white,
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Welcome, ',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.montserrat(
                                fontSize: 15, // Adjust the font size as needed
                                fontWeight: FontWeight.bold,
                                color: SwiftColors.white,
                              ),
                            ),
                            Obx(
                              () {
                                if (controller.profileloading.value) {
                                  // Display shimmer loader
                                  return const SwiftShimmerEffect(
                                      height: 88, width: 13);
                                } else {
                                  return Text(
                                    controller.user.value.fullName,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.montserrat(
                                      fontSize:
                                          29, // Adjust the font size as needed
                                      fontWeight: FontWeight.bold,
                                      color: SwiftColors.white,
                                    ),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: SwiftSizes.spaceBtwSections),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Body content with the parking image
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Image.asset(
                    'assets/image/parking_layout.png', // Replace with your uploaded image asset path
                    width: 300, // Adjust width to your needs
                    height: 300, // Adjust height to your needs
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '1 hour = RM 4.00\n(Payment begins after 15 minutes)',
                    style: GoogleFonts.montserrat(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  // Parking buttons with shimmer effect during loading
                  Obx(
                    () {
                      if (parkingController.isLoading.value) {
                        return Wrap(
                          spacing: 10.0,
                          runSpacing: 10.0,
                          alignment: WrapAlignment.center,
                          children: List.generate(
                            4,
                            (index) => const SwiftShimmerEffect(
                              height: 80,
                              width: 80,
                              radius: 40,
                            ),
                          ),
                        );
                      }

                      // Real-time parking buttons
                      return Wrap(
                        spacing: 10.0,
                        runSpacing: 10.0,
                        alignment: WrapAlignment.center,
                        children: [
                          _buildParkingButton("P1",
                              parkingController.parkingData["p1"] ?? "Free"),
                          _buildParkingButton("P2",
                              parkingController.parkingData["p2"] ?? "Free"),
                          _buildParkingButton("P3",
                              parkingController.parkingData["p3"] ?? "Free"),
                          _buildParkingButton("P4",
                              parkingController.parkingData["p4"] ?? "Free"),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Method to create a parking button with reactive color based on status
  Widget _buildParkingButton(String spotId, String status) {
    Color color = status == "Free" ? Colors.green : Colors.red;

    return Container(
      width: 80,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Center(
        child: Text(
          spotId,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}
