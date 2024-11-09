import 'package:flutter/material.dart';
import 'package:swiftpark_new/common/styles/spacing_styles.dart';
import 'package:swiftpark_new/common/widget/widget_login_signup/form_divider.dart';
import 'package:swiftpark_new/common/widget/widget_login_signup/social_button.dart';
import 'package:swiftpark_new/features/authentication/screen/login/widgets_login/login_form.dart';
import 'package:swiftpark_new/features/authentication/screen/login/widgets_login/login_header.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: SwiftSpacingstyle.paddingWithAppBarHeight,
          child: Column(
            children: [
              //Logo,Title,Sub-title
              SwiftLoginHeader(),

              SwiftLoginForm(),

              ///Divider
              SwiftFormDivider(
                dividerText: SwiftText.orSignInWith,
              ),

              SizedBox(
                height: SwiftSizes.spaceBtwSections,
              ),

              //Footer
              SwiftSocialButton()
            ],
          ),
        ),
      ),
    );
  }
}
