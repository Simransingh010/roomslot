// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:hill_quest/Customer/bloc/base_bloc.dart';
// import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
// import 'package:hill_quest/Seller/screens/subscriptionrequired/subscription_required.dart';

// import 'package:hill_quest/data/remote_service/models/request_models/sitepro_signup_request_model.dart';

// import 'package:hill_quest/utils/constants/sizes.dart';
// import 'package:hill_quest/utils/constants/text_strings.dart';
// import 'dart:io';
// import 'package:image_picker/image_picker.dart';
// import 'package:get/get.dart';
// import 'package:hill_quest/Customer/features/authentication/controllers.verification/verification_controller.dart';
// import 'dart:typed_data';
// import 'package:path_provider/path_provider.dart';

// import 'package:syncfusion_flutter_pdf/pdf.dart';

// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:hill_quest/utils/helpers/helper_functions.dart';

// // Import the dashboard screen

// class Verification3 extends StatefulWidget {
//   const Verification3({super.key});

//   @override
//   State<Verification3> createState() => _Verification3State();
// }

// class _Verification3State extends State<Verification3> {
//   final BaseBloc _siteproSignUp = BaseBloc();
//   File? _selectedPhoto;
//   List<File> _imageFileList = [];
//   File? _selectedPdfFile;
//   final controller = Get.find<VerificationController>();
//   String? dob;
//   File? file;

//   String? _photoError;
//   String? _aadharError;

//   bool _isFormValid() {
//     bool isValid = true;

//     if (_selectedPhoto == null) {
//       _photoError = 'Please select a profile picture';
//       isValid = false;
//     } else {
//       _photoError = null;
//     }

//     if (_selectedPdfFile == null) {
//       _aadharError = 'Please add your Aadhar Card';
//       isValid = false;
//     } else {
//       _aadharError = null;
//     }

//     return isValid;
//   }

//   void _showErrorSnackBar(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }

//   @override
//   void initState() {
//     super.initState();
//     dob = controller.userData['dob'] as String?;
//     // Load saved photo and PDF if available
//     // if (controller.userData['photo'] != null) {
//     //   _selectedPhoto = File(controller.userData['photo']);
//     // }
//     // if (controller.userData['adharCardPdf'] != null) {
//     //   _selectedPdfFile = File(controller.userData['adharCardPdf']);
//     // }
//   }

//   Future<void> _pickPhoto() async {
//     try {
//       await showModalBottomSheet(
//         context: context,
//         builder: (BuildContext context) {
//           return SafeArea(
//             child: Wrap(
//               children: <Widget>[
//                 ListTile(
//                   leading: Icon(Icons.photo_library),
//                   title: Text('Choose from Gallery'),
//                   onTap: () {
//                     Navigator.pop(context);
//                     _getImage(ImageSource.gallery);
//                   },
//                 ),
//                 ListTile(
//                   leading: Icon(Icons.photo_camera),
//                   title: Text('Take a Photo'),
//                   onTap: () {
//                     Navigator.pop(context);
//                     _getImage(ImageSource.camera);
//                   },
//                 ),
//               ],
//             ),
//           );
//         },
//       );
//     } catch (e) {
//       print("Error showing photo options: $e");
//     }
//   }

//   Future<void> _getImage(ImageSource source) async {
//     try {
//       final pickedFile = await ImagePicker().pickImage(source: source);
//       if (pickedFile != null) {
//         setState(() {
//           _selectedPhoto = File(pickedFile.path);
//         });
//         // Update the controller with the selected photo
//         controller.userData['photo'] = _selectedPhoto!.path;
//       }
//     } catch (e) {
//       print("Error picking photo: $e");
//     }
//   }

//   Future<void> _pickMultipleImages() async {
//     try {
//       final List<XFile>? images = await ImagePicker().pickMultiImage();
//       if (images != null && images.isNotEmpty) {
//         setState(() {
//           _imageFileList = images.map((image) => File(image.path)).toList();
//         });
//         // Automatically convert images to PDF
//         await _convertImageToPDF(context);
//       }
//     } catch (e) {
//       print("Error picking multiple images: $e");
//     }
//   }

//   Future<void> _convertImageToPDF(BuildContext ctx) async {
//     if (_imageFileList.isEmpty) {
//       ScaffoldMessenger.of(ctx).showSnackBar(
//         SnackBar(content: Text('No images selected')),
//       );
//       return;
//     }

//     //Create the PDF document
//     PdfDocument document = PdfDocument();

//     //Load the image.
//     for (int i = 0; i < _imageFileList.length; i++) {
//       //Add the page
//       PdfPage page = document.pages.add();

//       PdfImage image = PdfBitmap(await _readImageData(i));
//       //draw image to the first page
//       page.graphics.drawImage(image,
//           Rect.fromLTWH(0, 0, page.size.width - 50, page.size.height - 50));
//     }

//     //Save the document
//     List<int>? bytes;
//     await document.save().then((value) {
//       bytes = value;
//     });
//     //Dispose the document.
//     document.dispose();
//     //Get external storage directory
//     Directory? directory;

//     if (Platform.isAndroid) {
//       directory = await getExternalStorageDirectory();
//     }
//     if (Platform.isIOS) {
//       directory = await getApplicationDocumentsDirectory();
//     }

//     String path = directory!.path;
//     file = File('$path/Output.pdf ');
//     print("File: $file");
//     await file!.writeAsBytes(bytes!, flush: true);
//     _addActivity();
//     _selectedPdfFile = file;
//     controller.userData['adharCardPdf'] = _selectedPdfFile!.path;

//     setState(() {});
//     ScaffoldMessenger.of(ctx).showSnackBar(
//       SnackBar(content: Text('PDF file created automatically')),
//     );
//   }

//   Future<Uint8List> _readImageData(int index) async {
//     File imageFile = _imageFileList[index];
//     return await imageFile.readAsBytes();
//   }

//   void _addActivity() {
//     // Implement this method if needed
//   }

//   // Convert the date to YYYY-MM-DD format
//   String formatDate(String inputDate) {
//     final parts = inputDate.split('/');
//     if (parts.length == 3) {
//       return "${parts[2]}-${parts[1].padLeft(2, '0')}-${parts[0].padLeft(2, '0')}";
//     }
//     return inputDate; // Return original if can't parse
//   }

//   Future<void> _updateUserRole() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setString('user_role', 'customer siteprovider');
//     print('User role updated to: customer siteprovider');
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dark = RHelperFunctions.isDarkMode(context);
//     return BlocProvider(
//       create: (context) => BaseBloc(),
//       child: Scaffold(
//         extendBodyBehindAppBar: true,
//         appBar: AppBar(
//           backgroundColor: dark ? Colors.grey[900] : Colors.white,
//           elevation: 0,
//           // title: Text('Verification',
//           //     style: TextStyle(
//           //         color: dark ? Colors.white : Theme.of(context).primaryColor)),
//           centerTitle: true,
//         ),
//         body: BlocConsumer<BaseBloc, BaseState>(
//           listener: (context, state) {
//             if (state is SiteproSignupSuccessState) {
//               Navigator.of(context).pop();
//               _updateUserRole();

//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(
//                   content: const Text(
//                     'Site provider signed up successfully',
//                     style: TextStyle(color: Colors.white),
//                   ),
//                   backgroundColor: Colors.green,
//                   behavior: SnackBarBehavior.floating,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   margin: const EdgeInsets.all(10),
//                   elevation: 6,
//                 ),
//               );

//               Navigator.of(context).pushReplacement(
//                 MaterialPageRoute(
//                     builder: (context) => SubscriptionRequiredScreen()),
//               );
//             } else if (state is BaseErrorState) {
//               Navigator.of(context).pop();

//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.message)),
//               );
//             }
//           },
//           builder: (context, state) {
//             return Stack(
//               children: [
//                 _buildBackgroundGradient(dark),
//                 SingleChildScrollView(
//                   child: Padding(
//                     padding: EdgeInsets.all(RSizes.defaultSpace),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         SizedBox(height: 100),
//                         _buildHeaderSection(),
//                         SizedBox(height: 40),
//                         _buildProfilePicSection(),
//                         SizedBox(height: 40),
//                         _buildAadharCardSection(),
//                         SizedBox(height: 40),
//                         _buildSubmitButton(context),
//                       ],
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildBackgroundGradient(bool dark) {
//     return Container(
//       color: dark ? Colors.grey[900] : Colors.white,
//     );
//   }

//   Widget _buildHeaderSection() {
//     final dark = RHelperFunctions.isDarkMode(context);
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         FutureBuilder<String>(
//           future: SharedPreferences.getInstance()
//               .then((prefs) => prefs.getString('user_name') ?? 'User'),
//           builder: (context, snapshot) {
//             final userName = snapshot.data ?? 'User';
//             return Text("Welcome, $userName!",
//                 style: Theme.of(context).textTheme.headlineMedium);
//           },
//         ),
//         SizedBox(height: 10),
//         Text(
//           RTexts.greetingImageSubTitle,
//           style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                 color: dark ? Colors.white70 : Colors.black.withOpacity(0.8),
//               ),
//         ),
//       ],
//     );
//   }

//   Widget _buildProfilePicSection() {
//     final dark = RHelperFunctions.isDarkMode(context);
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Profile Picture',
//           style: Theme.of(context).textTheme.titleLarge?.copyWith(
//               color: dark ? Colors.white : Theme.of(context).primaryColor),
//         ),
//         SizedBox(height: 20),
//         Center(
//           child: GestureDetector(
//             onTap: _pickPhoto,
//             child: Container(
//               width: 150,
//               height: 150,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 border: Border.all(
//                     color: dark ? Colors.white : Theme.of(context).primaryColor,
//                     width: 3),
//                 color: dark ? Colors.grey[800] : Colors.grey[200],
//               ),
//               child: ClipOval(
//                 child: _selectedPhoto != null
//                     ? Image.file(_selectedPhoto!, fit: BoxFit.cover)
//                     : Icon(Icons.add_a_photo,
//                         size: 50,
//                         color: dark
//                             ? Colors.white
//                             : Theme.of(context).primaryColor),
//               ),
//             ),
//           ),
//         ),
//         if (_photoError != null)
//           Padding(
//             padding: const EdgeInsets.only(top: 8.0),
//             child: Text(
//               _photoError!,
//               style: TextStyle(color: Colors.red),
//             ),
//           ),
//       ],
//     );
//   }

//   Widget _buildAadharCardSection() {
//     final dark = RHelperFunctions.isDarkMode(context);
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           'Aadhar Card',
//           style: Theme.of(context).textTheme.titleLarge?.copyWith(
//               color: dark ? Colors.white : Theme.of(context).primaryColor),
//         ),
//         SizedBox(height: 20),
//         GestureDetector(
//           onTap: _showAadharOptions,
//           child: Container(
//             width: double.infinity,
//             height: 100,
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(15),
//               color: dark ? Colors.grey[800] : Colors.grey[200],
//             ),
//             child: Center(
//               child: _selectedPdfFile != null
//                   ? Text(
//                       'PDF File Created',
//                       style: TextStyle(
//                           color: dark
//                               ? Colors.white
//                               : Theme.of(context).primaryColor,
//                           fontSize: 18),
//                     )
//                   : Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Icon(Icons.upload_file,
//                             size: 40,
//                             color: dark
//                                 ? Colors.white
//                                 : Theme.of(context).primaryColor),
//                         SizedBox(height: 8),
//                         Text(
//                           'Tap to add Aadhar Card',
//                           style: TextStyle(
//                               color: dark ? Colors.white70 : Colors.black54),
//                         ),
//                       ],
//                     ),
//             ),
//           ),
//         ),
//         if (_aadharError != null)
//           Padding(
//             padding: const EdgeInsets.only(top: 8.0),
//             child: Text(
//               _aadharError!,
//               style: TextStyle(color: Colors.red),
//             ),
//           ),
//       ],
//     );
//   }

//   void _showAadharOptions() {
//     showModalBottomSheet(
//       context: context,
//       builder: (BuildContext context) {
//         return SafeArea(
//           child: Wrap(
//             children: <Widget>[
//               ListTile(
//                 leading: Icon(Icons.camera_alt),
//                 title: Text('Take Picture'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _getImage(ImageSource.camera);
//                 },
//               ),
//               ListTile(
//                 leading: Icon(Icons.photo_library),
//                 title: Text('Choose from Gallery'),
//                 onTap: () {
//                   Navigator.pop(context);
//                   _pickMultipleImages();
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }

//   Widget _buildSubmitButton(BuildContext context) {
//     final dark = RHelperFunctions.isDarkMode(context);
//     return BlocBuilder<BaseBloc, BaseState>(
//       builder: (context, state) {
//         return Container(
//           width: double.infinity,
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: dark ? Colors.blue : Colors.blue,
//               foregroundColor: Colors.white,
//               padding: EdgeInsets.symmetric(vertical: 16),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(30),
//               ),
//             ),
//             onPressed: (state is BaseLoadingState)
//                 ? null
//                 : () {
//                     if (_isFormValid()) {
//                       final requestModel = SiteproSignupRequestModel(
//                         full_name: controller.userData['fullName'] ?? '',
//                         email: controller.userData['email'] ?? '',
//                         phone_number: controller.userData['phone'] ?? '',
//                         gender: controller.userData['gender'] ?? '',
//                         state_id: controller.userData['state_id'] ?? '',
//                         district_id: controller.userData['district_id'] ?? '',
//                         address: controller.userData['address'] ?? '',
//                         date_of_birth:
//                             formatDate(controller.userData['dob'] ?? ''),
//                         city_id: controller.userData['city_id'] ?? '',
//                         photo: _selectedPhoto?.path ?? '',
//                         adhar_card: _selectedPdfFile?.path ?? '',
//                       );

//                       context.read<BaseBloc>().add(SiteproSignupEvents(
//                           siteproSignupRequestModel: requestModel));
//                     } else {
//                       setState(() {}); // Trigger rebuild to show error messages
//                       if (_photoError != null) {
//                         _showErrorSnackBar(_photoError!);
//                       } else if (_aadharError != null) {
//                         _showErrorSnackBar(_aadharError!);
//                       }
//                     }
//                   },
//             child: state is BaseLoadingState
//                 ? CircularProgressIndicator(
//                     color: dark ? Colors.blue : Theme.of(context).primaryColor)
//                 : Text(
//                     'Submit',
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//           ),
//         );
//       },
//     );
//   }
// }
