
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';

class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  bool _isFirstBar = true;

  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () => Get.offAll(() => const LoginScreen()),
            icon: const Icon(CupertinoIcons.clear),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(RSizes.defaultSpace),
          child: Column(
            children: [
              //Image

              Image(
                image: AssetImage(RImages.deliveryEmailIllustration),
                width: RHelperFunctions.screenWidth() * 0.6,
              ),
               SizedBox(
                height: RSizes.spaceBtwSections,
              ),
              //Title & Subtitle
              Text(
                RTexts.confirmEmail,
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
               SizedBox(
                height: RSizes.spaceBtwItems,
              ),
              Text(
                "support@codingwith.com",
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
               SizedBox(
                height: RSizes.spaceBtwSections,
              ),
               SizedBox(
                height: RSizes.spaceBtwItems,
              ),
              Text(
                RTexts.confirmEmailTitle,
                style: Theme.of(context).textTheme.labelLarge,
                textAlign: TextAlign.center,
              ),
               SizedBox(
                height: RSizes.spaceBtwSections,
              ),

              SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Get.to(() => MyBottomNavigationBar()
                        // SellerBottomNavigationBar()
                        ),
                    child: Text("Continue"),
                  )),
               SizedBox(
                height: RSizes.spaceBtwItems,
              ),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(RTexts.resendEmail),
                ),
              )
              //Button
            ],
          ),
        ),
      ),
    );
  }
}
