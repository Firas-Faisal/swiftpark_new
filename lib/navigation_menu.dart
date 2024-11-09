import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';

import 'package:swiftpark_new/features/authentication/screen/home/home_screen.dart';
import 'package:swiftpark_new/features/authentication/screen/parking_flow/parking_flow.dart';
import 'package:swiftpark_new/features/authentication/screen/settings/settings.dart';
import 'package:swiftpark_new/features/personalization/controllers/user_controller.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(NavigationController());

    return Scaffold(
      // Floating Action Button for generating QR code
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Get.to(() => const ParkingFlowScreen());
        },
        backgroundColor: Colors.orange,
        child: const Icon(Iconsax.car, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // Bottom Navigation Bar with only Home and Profile
      bottomNavigationBar: Obx(
        () => BottomAppBar(
          shape: const CircularNotchedRectangle(),
          notchMargin: 8.0,
          child: NavigationBarTheme(
            data: NavigationBarThemeData(
              indicatorColor: Colors.transparent,
              labelTextStyle: WidgetStateProperty.all(
                const TextStyle(color: Colors.grey),
              ),
            ),
            child: NavigationBar(
              height: 80,
              selectedIndex: controller.selectedIndex.value,
              onDestinationSelected: (index) {
                controller.selectedIndex.value = index;
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Iconsax.home),
                  selectedIcon: Icon(Iconsax.home, color: Colors.black),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Iconsax.user),
                  selectedIcon: Icon(Iconsax.user, color: Colors.black),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ),
      ),
      body: Obx(() => controller.screens[controller.selectedIndex.value]),
    );
  }
}

class NavigationController extends GetxController {
  final Rx<int> selectedIndex = 0.obs;
  final userController = UserController.instance; // Reference to UserController

  final screens = [
    const HomeScreen(),
    const SettingScreen(),
  ];
}
