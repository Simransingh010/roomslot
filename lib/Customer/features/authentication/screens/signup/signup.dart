// import 'package:ecommerce_fl/common/widgets/login_signup/formDivider.dart';
// import 'package:ecommerce_fl/common/widgets/login_signup/socialButton.dart';
// import 'package:ecommerce_fl/features/authentication/screens/signup/widgets/signup_form.dart';
// import 'package:ecommerce_fl/utils/constants/colors.dart';
// import 'package:ecommerce_fl/utils/constants/sizes.dart';
// import 'package:ecommerce_fl/utils/constants/text_strings.dart';
// import 'package:ecommerce_fl/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login_signup/formDivider.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login_signup/socialButton.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/widgets/signup_form.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
// / Add this import

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return BlocProvider(
      create: (context) => BaseBloc(),
      child: Scaffold(
        appBar: AppBar(),
        body: SingleChildScrollView(
          child: Padding(
              padding: EdgeInsets.all(RSizes.defaultSpace),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  //Title
                  Center(
                      child: Text(RTexts.signupTitle,
                          style: Theme.of(context).textTheme.headlineMedium)),
                  SizedBox(height: RSizes.spaceBtwSections),
                  //FORM
                  SignupForm(),
                  SizedBox(height: RSizes.spaceBtwSections),
                  // FormDivider(
                  //   dividerText: RTexts.orSignInWith.capitalize!,
                  // ),
                  // SizedBox(height: RSizes.spaceBtwSections),
                  // SocialButton(),
                  // SizedBox(height: RSizes.spaceBtwSections),
                  // Login Button
                  // Center(
                  //   child: TextButton(
                  //     onPressed: () {
                  //       Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //             builder: (context) => LoginScreen()),
                  //       );
                  //     },
                  //     child: Text(
                  //       'Already have an account? Login',
                  //       style: TextStyle(color: Theme.of(context).primaryColor),
                  //     ),
                  //   ),
                  // ),
                ],
              )),
        ),
      ),
    );
  }
}
