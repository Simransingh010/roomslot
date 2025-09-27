import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/Customer/models/sites_data_model.dart';

class PhotoFormScreen extends StatefulWidget {
  // final SiteData sitedata;

  const PhotoFormScreen({super.key});

  @override
  State<PhotoFormScreen> createState() => _PhotoFormScreenState();
}

class _PhotoFormScreenState extends State<PhotoFormScreen> {
  File? _selectedPhoto;
  int _bookingMonths = 1;
  Size? _imageSize;

  Future<void> _pickPhoto() async {
    try {
      final pickedFile =
          await ImagePicker().pickImage(source: ImageSource.gallery);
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

  void _incrementMonths() {
    setState(() {
      if (_bookingMonths < 6) {
        _bookingMonths += 1;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Maximum of 6 months can be selected.')),
        );
      }
    });
  }

  void _decrementMonths() {
    setState(() {
      if (_bookingMonths > 1) {
        _bookingMonths -= 1;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Minimum of 1 month must be selected.')),
        );
      }
    });
  }

  void _submitForm() {
    if (_selectedPhoto == null) {
      _showSkipConfirmationDialog();
      return;
    }

    _addItemToCart();
  }

  void _addItemToCart() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Item added to cart!'),
        action: SnackBarAction(
          label: 'Go to Cart',
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/cart',
            );
          },
        ),
      ),
    );
  }

  void _showSkipConfirmationDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Skip Photo Upload'),
          content: Text(
              'Are you sure you don\'t want to upload a picture of the ad?'),
          actions: [
            TextButton(
              child: Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text('Skip'),
              onPressed: () {
                Navigator.of(context).pop();
                _addItemToCart();
              },
            ),
          ],
        );
      },
    );
  }

  void _removePhoto() {
    setState(() {
      _selectedPhoto = null;
      _imageSize = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // final siteName = widget.sitedata.name;
    // final siteLocation = widget.sitedata.location;
    // final sitePrice = widget.sitedata.price;

    return Scaffold(
      appBar: AppBar(
        title: Text('Site Picture Upload'),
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
                    'Upload Ad',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                  ),
                  SizedBox(height: RSizes.spaceBtwSections),

                  // Display Site Data
                  Text(
                    'Site Name: ',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue.shade800,
                        ),
                  ),
                  Text(
                    'Location: ',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 18,
                          color: Colors.grey.shade700,
                        ),
                  ),
                  Text(
                    'Price: ₹',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 18,
                          color: Colors.green.shade800,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(height: RSizes.spaceBtwSections),
                  Text(
                    'Please select a picture of the ad You want to Display.',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                  ),
                  SizedBox(height: RSizes.spaceBtwSections),
                ],
              ),
              SizedBox(height: RSizes.spaceBtwInputFields),
              GestureDetector(
                onTap: _selectedPhoto == null ? _pickPhoto : null,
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
                              offset: Offset(0, 3),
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
                              offset: Offset(0, 3),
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
                        icon: Icon(Icons.refresh, color: Colors.white),
                        onPressed: _pickPhoto,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.red.shade800,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: IconButton(
                        icon: Icon(Icons.delete, color: Colors.white),
                        onPressed: _removePhoto,
                      ),
                    ),
                  ],
                ),
              ],
              SizedBox(height: RSizes.spaceBtwInputFields),
              SizedBox(
                child: Text(
                  'Please Select Number of Months to show your Ad',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.shade800,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      icon: Icon(Icons.remove, color: Colors.white),
                      onPressed: _decrementMonths,
                    ),
                  ),
                  SizedBox(width: 16),
                  Text(
                    '$_bookingMonths Months',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                  ),
                  SizedBox(width: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.shade800,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: IconButton(
                      icon: Icon(Icons.add, color: Colors.white),
                      onPressed: _incrementMonths,
                    ),
                  ),
                ],
              ),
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
              SizedBox(height: RSizes.spaceBtwInputFields),
              if (_selectedPhoto == null)
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 15),
                  ),
                  onPressed: _showSkipConfirmationDialog,
                  child: Text(
                    'Skip Photo Upload',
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
