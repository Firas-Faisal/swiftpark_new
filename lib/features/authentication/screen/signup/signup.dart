import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:swiftpark_new/common/widget/widget_login_signup/form_divider.dart';
import 'package:swiftpark_new/common/widget/widget_login_signup/social_button.dart';
import 'package:swiftpark_new/features/authentication/screen/signup/widget/signup_form.dart';
import 'package:swiftpark_new/utils/constants/sizes.dart';
import 'package:swiftpark_new/utils/constants/text_strings.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(SwiftSizes.defaultSpace),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            //title
            Text(SwiftText.signupTitle,
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: SwiftSizes.spaceBtwSections),
            //Form
            const SignUpForm(),
            const SizedBox(height: SwiftSizes.spaceBtwSections),
            //Divider

            SwiftFormDivider(dividerText: SwiftText.orSignUpWith.capitalize!),
            const SizedBox(height: SwiftSizes.spaceBtwSections),
            //Social button
            const SwiftSocialButton(),
          ]),
        ),
      ),
    );
  }
}
