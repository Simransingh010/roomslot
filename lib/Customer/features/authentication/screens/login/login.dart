import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/common/styles/spacing_styles.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login_signup/formDivider.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login_signup/loginForm.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login_signup/loginHeader.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class LoginScreen extends StatelessWidget {
  final String? email;
  final String? password;

  const LoginScreen({super.key, this.email, this.password});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: RSpacingStyle.paddingWithAppBarHeight,
            child: Column(
              children: [
               
                LoginHeader(dark: dark),
                LoginForm(email: email, password: password),
                const SizedBox(height: RSizes.spaceBtwItems),
                // SocialButton()
              ],
            ),
          ),
        ),
      ),
    );
  }
}
