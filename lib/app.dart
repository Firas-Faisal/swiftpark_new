import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/binding/general_binding.dart';
import 'package:swiftpark_new/features/authentication/screen/payment_success_screen/payment_success_screen.dart';
import 'package:swiftpark_new/utils/theme/theme.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      themeMode: ThemeMode.system,
      debugShowCheckedModeBanner: false,
      theme: TAppTheme.lightTheme,
      initialBinding: GeneralBinding(),
      home: const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: CircularProgressIndicator(
            color: Colors.blue,
          ),
        ),
      ),
      getPages: [
        GetPage(
          name: '/payment-success',
          page: () => const PaymentSuccessScreen(),
        ),
      ],
    );
  }
}
