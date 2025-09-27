import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/widgets/successLoading.dart';
import 'package:hill_quest/utils/constants/colors.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';

class LedAddListing extends StatefulWidget {
  const LedAddListing({super.key});

  @override
  _LedAddListingState createState() => _LedAddListingState();
}

class _LedAddListingState extends State<LedAddListing> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isMonthlySelected = true; // State to manage the selected button

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SizedBox(
        width: MediaQuery.sizeOf(context).width,
        height: MediaQuery.sizeOf(context).height,
        child: Padding(
          padding:  EdgeInsets.all(RSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // GREETING
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Almost Finished, Complete your Listing",
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                SizedBox(
                    height: RSizes.spaceBtwSections,
                  ),
                ],
              ),
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                SizedBox(
                      height: RSizes.spaceBtwInputFields,
                    ),
                    Text(
                      "Sell Price",
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
     SizedBox(
                      height: RSizes.spaceBtwInputFields * 0.5,
                    ),
                    TextFormField(
                      decoration: const InputDecoration(
                        labelText: RTexts.sellPriceTextField,
                        hintText: RTexts.sellPriceTextField,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: Colors.grey,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.all(Radius.circular(13)),
                          borderSide: BorderSide(
                            color: Colors.blue,
                          ),
                        ),
                      ),
                    ),
                   SizedBox(
                      height: RSizes.spaceBtwSections,
                    ),
                    Row(
                      children: [
                        ElevatedButton(
                          style: ButtonStyle(
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                            ),
                            backgroundColor: MaterialStateProperty.all(
                              isMonthlySelected
                                  ? RColors.primary
                                  : Colors.white,
                            ),
                            fixedSize: MaterialStateProperty.all(
                              Size.fromWidth(120),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              isMonthlySelected = true;
                            });
                          },
                          child: Text(
                            'Monthly',
                            style: TextStyle(
                              color: isMonthlySelected
                                  ? Colors.white
                                  : Colors.black,
                            ),
                          ),
                        ),
                        SizedBox(
                          width: RSizes.spaceBtwItems,
                        ),
                        ElevatedButton(
                          style: ButtonStyle(
                            shape: MaterialStateProperty.all(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(30),
                                ),
                              ),
                            ),
                            backgroundColor: MaterialStateProperty.all(
                              isMonthlySelected
                                  ? Colors.white
                                  : RColors.primary,
                            ),
                            fixedSize: MaterialStateProperty.all(
                              Size.fromWidth(120),
                            ),
                          ),
                          onPressed: () {
                            setState(() {
                              isMonthlySelected = false;
                            });
                          },
                          child: Text(
                            'Yearly',
                            style: TextStyle(
                              color: isMonthlySelected
                                  ? Colors.black
                                  : Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.05,
              ),
              // UserProfButton(btnText: "Sumbit", btnHoriMargin: 0, btnVerMargin: 200, nextWidgetBuilder:SuccessLoading())
              Container(
                margin: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                child: SizedBox(
                    width: double.infinity,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.blue.shade800,
                            Colors.blue.shade200,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          shadowColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10.0),
                          ),
                        ),
                        // style: ElevatedButton.styleFrom
                        // (
                        // ),
                        // onPressed: () => Get.to(() => nextWidgetBuilder(context)),

                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            // Form is valid, proceed with submission
                            // Show toast and navigate to SuccessLoading screen
                            Fluttertoast.showToast(
                              msg: "Added Successfully!",
                              toastLength: Toast.LENGTH_SHORT,
                            );
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SuccessLoading(
                                  screenType: 'LED',
                                ),
                              ),
                            );
                          } else {
                            // Form is not valid, show error message or handle accordingly
                            Fluttertoast.showToast(
                              msg: "Please enter sell price",
                              toastLength: Toast.LENGTH_SHORT,
                            );
                          }
                        },

                        // Navigator.of(context).push(
                        //   MaterialPageRoute(builder: (context) => SuccessLoading()),
                        // );

                        child: Text(
                          "Submit",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    )),
              )
              // Align(
              //   alignment: Alignment.bottomRight,
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(30),
              //       ),
              //       padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              //       backgroundColor: RColors.primary,
              //     ),
              //     onPressed: () {
              //       // Handle final submit action
              //       print('Final Submit Button Pressed');
              //     },
              //     child: Text(
              //       'Submit',
              //       style: TextStyle(fontSize: 18),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/AddSiteScreen/screens/AddListing/widgets/addListingButton.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/AddSiteScreen/widgets/addSite_next_button.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/AddSiteScreen/widgets/type.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/signup/verify_email.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/signup/widgets/terms_conditions_checkbox.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/verification/widgets/gender.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/verification/widgets/verification_dot_navigation.dart';
// import 'package:hill_quest/Costumer/features/authentication/screens/verification/widgets/verification_next_button.dart';
// import 'package:hill_quest/utils/constants/sizes.dart';
// import 'package:hill_quest/utils/constants/text_strings.dart';
// import 'package:iconsax/iconsax.dart';

// class AddListing extends StatelessWidget {
//   const AddListing({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(),
//       body: SizedBox(
//         width: MediaQuery.sizeOf(context).width,
//         height: MediaQuery.sizeOf(context).height,
//         child: Padding(
//           padding: const EdgeInsets.all(RSizes.defaultSpace),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               //GREETING
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Text(RTexts.greetingTitle,
//                   //     style: Theme.of(context).textTheme.headlineMedium),
//                   // const SizedBox(
//                   //   height: RSizes.spaceBtwSections,
//                   // ),
//                   Text("Almost Finished, Complete your Listing",
//                       style: Theme.of(context).textTheme.headlineSmall),
//                   const SizedBox(
//                     height: RSizes.spaceBtwSections,
//                   ),
//                 ],
//               ),
//               Form(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [

//                     const SizedBox(
//                       height: RSizes.spaceBtwInputFields,
//                     ),
//                     Text("Sell Price",
//                         style: Theme.of(context).textTheme.headlineSmall),
//                     const SizedBox(
//                       height: RSizes.spaceBtwInputFields * 0.5,
//                     ),
//                     TextFormField(
//                       decoration: const InputDecoration(
//                         labelText: RTexts.sellPriceTextField,
//                         hintText: RTexts.sellPriceTextField,
//                         // Customize the color of the bottom line
//                         border: OutlineInputBorder(
//                           borderSide: BorderSide(
//                               color:
//                                   Colors.grey), // Default color of all borders
//                         ),
//                         focusedBorder: OutlineInputBorder(
//                           borderRadius: BorderRadius.all(Radius.circular(13)),
//                           borderSide: BorderSide(
//                               color: Colors
//                                   .blue), // Color of the bottom line when focused
//                         ),
//                         // suffixIcon: Icon(Iconsax.call),
//                       ),
//                     ),
//                     // const SizedBox(
//                     //   height: RSizes.spaceBtwInputFields,
//                     // ),
//                     // Text("Rent Price",
//                     //     style: Theme.of(context).textTheme.headlineSmall),
//                     // const SizedBox(
//                     //   height: RSizes.spaceBtwInputFields * 0.5,
//                     // ),
//                     // TextFormField(
//                     //   decoration: const InputDecoration(
//                     //     labelText: RTexts.rentPriceTextField,
//                     //     hintText: RTexts.rentPriceTextField,
//                     //     // Customize the color of the bottom line
//                     //     border: OutlineInputBorder(
//                     //       borderSide: BorderSide(
//                     //           color:
//                     //               Colors.grey), // Default color of all borders
//                     //     ),
//                     //     focusedBorder: OutlineInputBorder(
//                     //       borderRadius: BorderRadius.all(Radius.circular(13)),
//                     //       borderSide: BorderSide(
//                     //           color: Colors
//                     //               .blue), // Color of the bottom line when focused
//                     //     ),
//                     //     // suffixIcon: Icon(Iconsax.call),
//                     //   ),
//                     // ),
//                     // Type(),
//                     // const SizedBox(
//                     //   height: RSizes.spaceBtwInputFields,
//                     // // ),
//                     // Column(
//                     //   crossAxisAlignment: CrossAxisAlignment.start,
//                     //   children: [
//                     //     Text("Size"),
//                     //     SizedBox(
//                     //       height: 10,
//                     //     ),
//                     //     Row(
//                     //       children: [
//                     //         Container(
//                     //           width: MediaQuery.sizeOf(context).width * 0.18,
//                     //           child: TextFormField(
//                     //             decoration: const InputDecoration(
//                     //               // labelText: RTexts.instagramUserName,
//                     //               hintText: RTexts.sizeWidthTextField,

//                     //               border: OutlineInputBorder(
//                     //                 borderSide: BorderSide(
//                     //                     color: Colors
//                     //                         .grey), // Default color of all borders
//                     //               ),
//                     //               focusedBorder: OutlineInputBorder(
//                     //                 borderRadius:
//                     //                     BorderRadius.all(Radius.circular(13)),
//                     //                 borderSide: BorderSide(
//                     //                     color: Colors
//                     //                         .blue), // Color of the bottom line when focused
//                     //               ),
//                     //               // suffixIcon: Icon(Iconsax.call),
//                     //             ),
//                     //           ),
//                     //         ),
//                     //         SizedBox(
//                     //           width: 10,
//                     //         ),
//                     //         Container(
//                     //           width: MediaQuery.sizeOf(context).width * 0.18,
//                     //           child: TextFormField(
//                     //             decoration: const InputDecoration(
//                     //               // labelText: RTexts.sizeWidth,
//                     //               hintText: RTexts.sizeLengthTextField,
//                     //               border: OutlineInputBorder(
//                     //                 borderSide: BorderSide(
//                     //                     color: Colors
//                     //                         .grey), // Default color of all borders
//                     //               ),
//                     //               focusedBorder: OutlineInputBorder(
//                     //                 borderRadius:
//                     //                     BorderRadius.all(Radius.circular(13)),
//                     //                 borderSide: BorderSide(
//                     //                     color: Colors
//                     //                         .blue), // Color of the bottom line when focused
//                     //               ),
//                     //               // suffixIcon: Icon(Iconsax.call),
//                     //             ),
//                     //           ),
//                     //         ),
//                     //       ],
//                     //     ),
//                     //   ],
//                     // ),
//                     // const SizedBox(
//                     //   height: RSizes.spaceBtwInputFields,
//                     // ),
//                     // TextFormField(
//                     //   decoration: const InputDecoration(
//                     //     labelText: RTexts.sft,
//                     //     hintText: RTexts.sftTextField,
//                     //     border: UnderlineInputBorder(
//                     //       borderSide: BorderSide(
//                     //           color: Colors
//                     //               .grey), // Customize the bottom border color
//                     //     ),

//                     //     // suffixIcon: Icon(Iconsax.call),
//                     //   ),
//                     // ),
//                     const SizedBox(
//                       height: RSizes.spaceBtwSections,
//                     ),
//                     Row(
//                       children: [
//                         // Text('hi'),
//                         ElevatedButton(
//                           style: ButtonStyle(
//                               shape: MaterialStateProperty.all(
//                                   RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.all(
//                                           Radius.circular(30)))),
//                               fixedSize: MaterialStateProperty.all(
//                                   Size.fromWidth(80))),
//                           onPressed: () {},
//                           child: Text('Monthly'),
//                         ),
//                         SizedBox(
//                           width: RSizes.spaceBtwItems,
//                         ),
//                         ElevatedButton(
//                           onPressed: () {},
//                           child: Text(
//                             'Yearly',
//                             style: TextStyle(
//                               color: Colors.black,
//                             ),
//                           ),
//                           style: ButtonStyle(
//                               backgroundColor:
//                                   MaterialStateProperty.all(Colors.white),
//                               shape: MaterialStateProperty.all(
//                                   RoundedRectangleBorder(
//                                       borderRadius: BorderRadius.all(
//                                           Radius.circular(30)))),
//                               fixedSize: MaterialStateProperty.all(
//                                   Size.fromWidth(80))),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height * 0.05,
//               ),
//               // Align(
//               //   alignment: Alignment.bottomRight,
//               //   child: AddsiteNextButton(),
//               // )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
