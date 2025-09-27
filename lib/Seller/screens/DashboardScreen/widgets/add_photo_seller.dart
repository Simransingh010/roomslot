import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/UserBooking/userBooking.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/utils/theme/custom_themes/text_theme.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/constants/sizes.dart';

class SellerPhotoScreen extends StatefulWidget {
  const SellerPhotoScreen({super.key});

  @override
  State<SellerPhotoScreen> createState() => _SellerPhotoScreenState();
}

class _SellerPhotoScreenState extends State<SellerPhotoScreen> {
  File? _selectedPhoto;
  Size? _imageSize;

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source);
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        final imageSize = await _getImageSize(file);
        setState(() {
          _selectedPhoto = file;
          _imageSize = imageSize;
        });
      }
    } catch (e) {
      print("Error picking photo: $e");
    }
  }

  Future<Size> _getImageSize(File file) async {
    final completer = Completer<Size>();
    final image = FileImage(file);
    image.resolve(const ImageConfiguration()).addListener(
      ImageStreamListener(
        (ImageInfo info, bool _) {
          completer.complete(Size(
            info.image.width.toDouble(),
            info.image.height.toDouble(),
          ));
        },
      ),
    );
    return completer.future;
  }

  void _removePhoto() {
    setState(() {
      _selectedPhoto = null;
      _imageSize = null;
    });
  }

  void _submitForm() {
    if (_selectedPhoto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a photo.')),
      );
      return;
    }

    // Handle form submission logic here

    // Show a snackbar indicating success
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Photo submitted successfully.')),
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SellerBottomNavigationBar(
          selectedIndex: 0,
        ),
      ),
    );
  }

  void _showPhotoSourceDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Photo Source'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickPhoto(ImageSource.gallery);
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(context);
                _pickPhoto(ImageSource.camera);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Site Picture Upload'),
        backgroundColor: Colors.blue.shade800,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(RSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // GREETING
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Upload Site Picture',
                    style: RTextTheme.lightTextTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                  ),
                   SizedBox(height: RSizes.spaceBtwSections),
                  Text(
                    'Please select a picture of the site.',
                    style: RTextTheme.lightTextTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                  SizedBox(height: RSizes.spaceBtwSections),
                  // Display Site Data
                ],
              ),
               SizedBox(height: RSizes.spaceBtwInputFields),
              GestureDetector(
                onTap: _selectedPhoto == null ? _showPhotoSourceDialog : null,
                child: _selectedPhoto != null
                    ? Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: const Color.fromARGB(133, 214, 214, 214),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: AspectRatio(
                            aspectRatio: _imageSize!.width / _imageSize!.height,
                            child: Image.file(
                              _selectedPhoto!,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      )
                    : Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(
                            color: const Color.fromARGB(133, 214, 214, 214),
                            width: 2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.5),
                              spreadRadius: 2,
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Center(
                          child: Image.asset(
                            RImages.addImage,
                            color: Colors.grey,
                            fit: BoxFit.fitHeight,
                            width: 50,
                            height: 50,
                          ),
                        ),
                      ),
              ),
              if (_selectedPhoto != null) ...[
                SizedBox(height: RSizes.spaceBtwInputFields),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.blue.shade800,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.refresh, color: Colors.white),
                        onPressed: _showPhotoSourceDialog,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.red.shade800,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.white),
                        onPressed: _removePhoto,
                      ),
                    ),
                  ],
                ),
              ],
              SizedBox(height: RSizes.spaceBtwInputFields),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade800,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  padding: EdgeInsets.symmetric(vertical: 15),
                ),
                onPressed: _submitForm,
                child: Text(
                  'Submit',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
