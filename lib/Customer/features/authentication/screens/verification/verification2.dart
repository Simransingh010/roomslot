// import 'dart:ui';

// import 'package:flutter/material.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hill_quest/data/remote_service/models/request_models/city_request_model.dart';
// import 'package:hill_quest/data/remote_service/models/request_models/district_request_model.dart';
// import 'package:hill_quest/utils/constants/sizes.dart';
// import 'package:hill_quest/utils/constants/text_strings.dart';
// import 'package:get/get.dart';
// import 'package:hill_quest/Customer/features/authentication/controllers.verification/verification_controller.dart';
// import 'package:hill_quest/utils/helpers/helper_functions.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:shimmer/shimmer.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:geocoding/geocoding.dart';
// import 'package:permission_handler/permission_handler.dart';

// import '../../../../bloc/base_bloc.dart';

// class Verification2 extends StatefulWidget {
//   const Verification2({super.key});

//   @override
//   State<Verification2> createState() => _Verification2State();
// }

// class _Verification2State extends State<Verification2> {
//   final addressController = TextEditingController();
//   final GlobalKey<FormState> formKey = GlobalKey<FormState>();
//   final controller = Get.find<VerificationController>();
//   final BaseBloc _statesBloc = BaseBloc();
//   final BaseBloc _districtBloc = BaseBloc();
//   final BaseBloc _cityBloc = BaseBloc();
//   bool showDistrict = false;
//   bool showCity = false;
//   //
//   // String selectedState = 'Select State';
//   // String selectedDistrict = 'Select District';
//   String? dob;
//   List<dynamic> states = [];
//   List<dynamic> districts = [];
//   List<dynamic> cities = [];
//   String? selectedState;
//   String? selectedDistrict;
//   String? selectedCity;
//   bool _isLoadingLocation = false;

//   bool _isFormValid() {
//     return formKey.currentState != null &&
//         formKey.currentState!.validate() &&
//         selectedState != 'Select State' &&
//         selectedDistrict != 'Select District' &&
//         addressController.text.isNotEmpty;
//   }

//   @override
//   void initState() {
//     super.initState();
//     _statesBloc.add(GetStatesEvent());

//     // Load saved data from controller
//     dob = controller.userData['dob'] as String?;
//     addressController.text = controller.userData['address'] ?? '';
//     selectedState = controller.userData['state'];
//     selectedDistrict = controller.userData['district'];
//   }

//   // Updated list of Indian states

//   Widget _buildShimmerDropdown() {
//     return Shimmer.fromColors(
//       baseColor: Colors.grey[300]!,
//       highlightColor: Colors.grey[100]!,
//       child: Container(
//         height: 60,
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(8),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.grey.withOpacity(0.2),
//               spreadRadius: 1,
//               blurRadius: 5,
//               offset: Offset(0, 2),
//             ),
//           ],
//         ),
//         child: ClipRRect(
//           borderRadius: BorderRadius.circular(8),
//           child: BackdropFilter(
//             filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
//             child: Container(
//               color: Colors.white.withOpacity(0.1),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Future<void> _getCurrentLocationAndFillAddress() async {
//     setState(() => _isLoadingLocation = true);

//     try {
//       bool permissionsGranted = await _checkPermissions();
//       if (permissionsGranted) {
//         Position position = await _getCurrentPosition();
//         String address = await _getAddressFromLatLng(position);
//         setState(() {
//           addressController.text = address;
//         });
//       }
//     } catch (e) {
//       print('Error getting location: $e');
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to get location. Please try again.')),
//       );
//     } finally {
//       setState(() => _isLoadingLocation = false);
//     }
//   }

//   Future<bool> _checkPermissions() async {
//     var locationStatus = await Permission.locationWhenInUse.status;
//     if (!locationStatus.isGranted) {
//       var status = await Permission.locationWhenInUse.request();
//       return status.isGranted;
//     }
//     return true;
//   }

//   Future<Position> _getCurrentPosition() async {
//     bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
//     if (!serviceEnabled) {
//       throw Exception('Location services are disabled.');
//     }

//     return await Geolocator.getCurrentPosition(
//       desiredAccuracy: LocationAccuracy.high,
//       timeLimit: Duration(seconds: 10),
//     );
//   }

//   Future<String> _getAddressFromLatLng(Position position) async {
//     try {
//       List<Placemark> placemarks = await placemarkFromCoordinates(
//         position.latitude,
//         position.longitude,
//       );
//       if (placemarks.isNotEmpty) {
//         Placemark place = placemarks[0];
//         return "${place.street}, ${place.subLocality}, ${place.locality}, ${place.postalCode}, ${place.country}";
//       }
//     } catch (e) {
//       print('Error getting address: $e');
//     }
//     return "";
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dark = RHelperFunctions.isDarkMode(context);
//     return Scaffold(
//       appBar: AppBar(),
//       body: SingleChildScrollView(
//         child: SizedBox(
//           width: 600,
//           height: MediaQuery.of(context).size.height * 0.9,
//           child: Padding(
//             padding: EdgeInsets.all(RSizes.defaultSpace),
//             child: Form(
//               key: formKey,
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   //GREETING
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const SizedBox(
//                         height: RSizes.spaceBtwSections,
//                       ),
//                       Container(
//                           child: Text(RTexts.greetingSubTitle,
//                               style:
//                                   Theme.of(context).textTheme.headlineSmall)),
//                       const SizedBox(
//                         height: RSizes.spaceBtwSections,
//                       ),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       const SizedBox(
//                         height: RSizes.spaceBtwInputFields,
//                       ),
//                       BlocProvider(
//                         create: (context) => BaseBloc(),
//                         child: BlocConsumer<BaseBloc, BaseState>(
//                           bloc: _statesBloc,
//                           listener: (context, state) {
//                             if (state is GetStatesSuccessState) {
//                               // Find Himachal Pradesh in the list of states
//                               final himachalPradesh =
//                                   state.getStatesResponseModel.data!.firstWhere(
//                                 (stateModel) =>
//                                     stateModel.name?.toLowerCase() ==
//                                     'himachal pradesh',
//                                 orElse: () =>
//                                     state.getStatesResponseModel.data!.first,
//                               );

//                               // Set the selected state to Himachal Pradesh
//                               setState(() {
//                                 selectedState = himachalPradesh.id.toString();
//                                 showDistrict = true;
//                               });

//                               // Fetch districts for Himachal Pradesh
//                               _districtBloc.add(DistrictEvent(
//                                 districtRequestModel: DistrictRequestModel(
//                                     stateId: selectedState),
//                               ));
//                             }
//                           },
//                           builder: (context, state) {
//                             if (state is BaseLoadingState) {
//                               return _buildShimmerDropdown();
//                             } else if (state is GetStatesSuccessState) {
//                               return Column(
//                                 children: [
//                                   DropdownButtonFormField<String>(
//                                     decoration: const InputDecoration(
//                                       border: OutlineInputBorder(),
//                                       labelText: 'State',
//                                     ),
//                                     value: selectedState,
//                                     hint: Text('Select State'),
//                                     onChanged: (newValue) {
//                                       setState(() {
//                                         selectedState = newValue;
//                                         selectedDistrict = null;
//                                         selectedCity = null;
//                                         showDistrict = true;
//                                         showCity = false;
//                                       });
//                                       if (newValue != null) {
//                                         _districtBloc.add(DistrictEvent(
//                                           districtRequestModel:
//                                               DistrictRequestModel(
//                                                   stateId: newValue),
//                                         ));
//                                       }
//                                     },
//                                     items: state.getStatesResponseModel.data!
//                                         .map((stateModel) {
//                                       return DropdownMenuItem<String>(
//                                         value: stateModel.id.toString(),
//                                         child: Container(
//                                             width: MediaQuery.of(context)
//                                                     .size
//                                                     .width *
//                                                 0.7,
//                                             child: Text(
//                                               stateModel.name ?? "",
//                                               maxLines: 2,
//                                               overflow: TextOverflow.ellipsis,
//                                             )),
//                                       );
//                                     }).toList(),
//                                   ),
//                                   SizedBox(height: 20),
//                                   BlocProvider(
//                                     create: (context) => BaseBloc(),
//                                     child: BlocConsumer<BaseBloc, BaseState>(
//                                       bloc: _districtBloc,
//                                       listener: (context, state) {
//                                         if (state is DistrictSuccessState) {
//                                           setState(() {
//                                             selectedDistrict = null;
//                                             selectedCity = null;
//                                             showCity = false;
//                                           });
//                                         }
//                                       },
//                                       builder: (context, state) {
//                                         if (state is BaseLoadingState) {
//                                           return _buildShimmerDropdown();
//                                         } else if (state
//                                                 is DistrictSuccessState ||
//                                             selectedDistrict != null) {
//                                           return DropdownButtonFormField<
//                                               String>(
//                                             decoration: InputDecoration(
//                                               border: OutlineInputBorder(),
//                                               labelText: 'District',
//                                             ),
//                                             value: selectedDistrict,
//                                             hint: Text('Select District'),
//                                             onChanged: (newValue) {
//                                               setState(() {
//                                                 selectedDistrict = newValue;
//                                                 selectedCity = null;
//                                                 showCity = true;
//                                               });
//                                               if (newValue != null) {
//                                                 _cityBloc.add(CityEvent(
//                                                   cityRequestModel:
//                                                       CityRequestModel(
//                                                           districtId: newValue),
//                                                 ));
//                                               }
//                                             },
//                                             items: state is DistrictSuccessState
//                                                 ? state
//                                                     .districtResponseModel.data!
//                                                     .map((district) {
//                                                     return DropdownMenuItem<
//                                                         String>(
//                                                       value: district.id
//                                                           .toString(),
//                                                       child: Container(
//                                                           width: MediaQuery.of(
//                                                                       context)
//                                                                   .size
//                                                                   .width *
//                                                               0.7,
//                                                           child: Text(
//                                                             district.name ?? "",
//                                                             maxLines: 2,
//                                                             overflow:
//                                                                 TextOverflow
//                                                                     .ellipsis,
//                                                           )),
//                                                     );
//                                                   }).toList()
//                                                 : [],
//                                           );
//                                         } else {
//                                           return Container();
//                                         }
//                                       },
//                                     ),
//                                   ),
//                                   SizedBox(height: 20),
//                                   BlocProvider(
//                                     create: (context) => BaseBloc(),
//                                     child: BlocConsumer<BaseBloc, BaseState>(
//                                       bloc: _cityBloc,
//                                       listener: (context, state) {
//                                         // Implement listener if needed
//                                       },
//                                       builder: (context, state) {
//                                         if (state is BaseLoadingState) {
//                                           return _buildShimmerDropdown();
//                                         } else if (state is CitySuccessState &&
//                                             showCity) {
//                                           return DropdownButtonFormField<
//                                               String>(
//                                             decoration: InputDecoration(
//                                               border: OutlineInputBorder(),
//                                               labelText: 'City',
//                                             ),
//                                             value: selectedCity,
//                                             hint: Text('Select City'),
//                                             onChanged: (newValue) {
//                                               setState(() {
//                                                 selectedCity = newValue;
//                                               });
//                                             },
//                                             items: state.cityResponseModel.data!
//                                                 .map((city) {
//                                               return DropdownMenuItem<String>(
//                                                 value: city.id.toString(),
//                                                 child: Container(
//                                                     width:
//                                                         MediaQuery.of(context)
//                                                                 .size
//                                                                 .width *
//                                                             0.7,
//                                                     child: Text(
//                                                       city.name ?? "",
//                                                       maxLines: 2,
//                                                       overflow:
//                                                           TextOverflow.ellipsis,
//                                                     )),
//                                               );
//                                             }).toList(),
//                                           );
//                                         } else {
//                                           return Container();
//                                         }
//                                       },
//                                     ),
//                                   ),
//                                 ],
//                               );
//                             } else {
//                               return Container(); // Handle other states
//                             }
//                           },
//                         ),
//                       ),
//                       SizedBox(
//                         height: RSizes.spaceBtwInputFields,
//                       ),
//                       _buildTextField(
//                         addressController,
//                         'Address',
//                         Icons.home,
//                         validator: (value) {
//                           if (value == null || value.isEmpty) {
//                             return 'Please enter your address';
//                           }
//                           return null;
//                         },
//                       ),
//                       const SizedBox(
//                         height: RSizes.spaceBtwSections,
//                       ),
//                       ElevatedButton(
//                         onPressed: () {
//                           if (_isFormValid()) {
//                             controller.updateUserData({
//                               'state': selectedState ?? "",
//                               'district': selectedDistrict ?? "",
//                               'address': addressController.text,
//                               'dob': dob,
//                             });
//                             controller.nextPage();
//                           } else {
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text('Please fill all fields')),
//                             );
//                           }
//                         },
//                         child: Text('Next'),
//                         style: ElevatedButton.styleFrom(
//                           minimumSize: Size(double.infinity, 50),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTextField(
//     TextEditingController controller,
//     String label,
//     IconData prefixIcon, {
//     String? Function(String?)? validator,
//   }) {
//     final dark = RHelperFunctions.isDarkMode(context);
//     final bool isAddress = label == 'Address';
//     return TextFormField(
//       controller: controller,
//       maxLines:
//           isAddress ? null : 1, // null for Address to allow unlimited lines
//       minLines: isAddress ? 3 : 1, // 3 lines minimum for Address, 1 for others
//       keyboardType: isAddress ? TextInputType.multiline : TextInputType.text,
//       textInputAction:
//           isAddress ? TextInputAction.newline : TextInputAction.done,
//       style: TextStyle(color: dark ? Colors.white : Colors.black),
//       decoration: InputDecoration(
//         labelText: label,
//         alignLabelWithHint: true,
//         labelStyle: TextStyle(color: dark ? Colors.white70 : Colors.grey),
//         floatingLabelStyle: TextStyle(
//             color: dark ? Colors.white : Theme.of(context).primaryColor),
//         prefixIcon: Icon(prefixIcon,
//             size: 20, color: dark ? Colors.white70 : Colors.grey),
//         suffixIcon: isAddress
//             ? IconButton(
//                 icon: _isLoadingLocation
//                     ? SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: CircularProgressIndicator(
//                           strokeWidth: 2,
//                           valueColor: AlwaysStoppedAnimation<Color>(dark
//                               ? Colors.white
//                               : Theme.of(context).primaryColor),
//                         ),
//                       )
//                     : Icon(Icons.my_location,
//                         color: dark ? Colors.white70 : Colors.grey),
//                 onPressed: _isLoadingLocation
//                     ? null
//                     : _getCurrentLocationAndFillAddress,
//               )
//             : null,
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: BorderSide.none,
//         ),
//         filled: true,
//         fillColor: dark ? Colors.grey[800] : Colors.grey[200],
//         contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
//       ),
//       validator: validator,
//     );
//   }

//   Widget _buildDropdown({
//     required BuildContext context,
//     required String title,
//     required String value,
//     required List<String> items,
//     required ValueChanged<String?>? onChanged,
//   }) {
//     final dark = RHelperFunctions.isDarkMode(context);
//     return GestureDetector(
//       onTap: onChanged != null
//           ? () {
//               _showPicker(context, title, value, items, onChanged);
//             }
//           : null,
//       child: InputDecorator(
//         decoration: InputDecoration(
//           labelText: title,
//           labelStyle: TextStyle(color: dark ? Colors.white70 : Colors.grey),
//           floatingLabelStyle: TextStyle(
//               color: dark ? Colors.white : Theme.of(context).primaryColor),
//           suffixIcon: Icon(Icons.arrow_drop_down,
//               color: dark ? Colors.white70 : Colors.grey),
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(13),
//           ),
//           filled: true,
//           fillColor: dark ? Colors.grey[800] : Colors.grey[200],
//         ),
//         child: Text(value,
//             style: TextStyle(color: dark ? Colors.white : Colors.black)),
//       ),
//     );
//   }

//   void _showPicker(
//     BuildContext context,
//     String title,
//     String currentValue,
//     List<String> items,
//     ValueChanged<String?> onChanged,
//   ) {
//     showCupertinoModalPopup<void>(
//       context: context,
//       builder: (BuildContext context) {
//         return Stack(
//           children: [
//             Positioned(
//               bottom: 0,
//               left: 0,
//               right: 0,
//               child: Container(
//                 height: 300,
//                 padding: const EdgeInsets.only(top: 6.0),
//                 margin: EdgeInsets.only(
//                   bottom: MediaQuery.of(context).viewInsets.bottom,
//                 ),
//                 decoration: BoxDecoration(
//                   color: CupertinoColors.systemBackground.resolveFrom(context),
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//                 ),
//                 child: SafeArea(
//                   top: false,
//                   child: Column(
//                     children: [
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           CupertinoButton(
//                             child: const Text('Cancel'),
//                             onPressed: () => Navigator.of(context).pop(),
//                           ),
//                           CupertinoButton(
//                             child: const Text('Done'),
//                             onPressed: () => Navigator.of(context).pop(),
//                           ),
//                         ],
//                       ),
//                       Expanded(
//                         child: CupertinoPicker(
//                           magnification: 1.22,
//                           squeeze: 1.2,
//                           useMagnifier: true,
//                           itemExtent: 32,
//                           scrollController: FixedExtentScrollController(
//                             initialItem: items.indexOf(currentValue),
//                           ),
//                           onSelectedItemChanged: (int selectedIndex) {
//                             onChanged(items[selectedIndex]);
//                           },
//                           children: items.map((String value) {
//                             return Center(child: Text(value));
//                           }).toList(),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _showWarning(BuildContext context, String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.orange,
//         duration: Duration(seconds: 2),
//       ),
//     );
//   }
// }
