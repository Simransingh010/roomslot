import 'package:flutter/material.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/widgets/add_photo_later.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
// import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:shimmer/shimmer.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path_provider/path_provider.dart' as path_provider;
import 'package:path/path.dart' as path;

import 'package:http_parser/http_parser.dart';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

class SellerBooking extends StatefulWidget {
  const SellerBooking({super.key});

  @override
  _SellerBookingState createState() => _SellerBookingState();
}

class _SellerBookingState extends State<SellerBooking> {
  List<dynamic> bookings = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchBookings();
  }

  Future<void> fetchBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('access_token') ?? '';

    try {
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/siteprovider/orders'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          bookings = data['data'];
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Bookings',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ),
        backgroundColor: Theme.of(context).colorScheme.background,
        elevation: 0,
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: isLoading
          ? ShimmerBookingList()
          : bookings.isEmpty
              ? NoBookingsMessage()
              : ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: bookings.length,
                  itemBuilder: (context, index) {
                    return BookingCard(booking: bookings[index]);
                  },
                ),
    );
  }
}

class BookingCard extends StatelessWidget {
  final Map<String, dynamic> booking;

  const BookingCard({Key? key, required this.booking}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool isCompleted = booking['site_status'] == true;
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: colorScheme.outline,
          width: 1,
        ),
      ),
      color: colorScheme.surface,
      child: Column(
        children: [
          _buildStatusBar(isCompleted, context),
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Booking #${booking['uniqueid'] ?? booking['order_id'] ?? 'N/A'}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 8),
                if (booking['booking_from'] != null &&
                    booking['booking_till'] != null)
                  Text(
                    'Duration: ${booking['booking_from']} - ${booking['booking_till']}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                if (booking['months'] > 0)
                  Text(
                    'Months: ${booking['months']}',
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                SizedBox(height: 12),
                ItemCard(item: booking),
                SizedBox(height: 12),
                Text(
                  'Total Amount: ₹${booking['amount'].toStringAsFixed(2)}',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Order Date: ${booking['order_date'] ?? 'N/A'}',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                Text(
                  'Status: ${booking['order_status_label'] ?? 'N/A'}',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBar(bool isCompleted, BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: isCompleted ? colorScheme.primary : colorScheme.secondary,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(12),
          topRight: Radius.circular(12),
        ),
      ),
      child: Text(
        isCompleted
            ? 'Completed'
            : booking['order_status_label'] ?? 'Under Process',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isCompleted ? colorScheme.onPrimary : colorScheme.onSecondary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class ItemCard extends StatefulWidget {
  final Map<String, dynamic> item;

  const ItemCard({Key? key, required this.item}) : super(key: key);

  @override
  _ItemCardState createState() => _ItemCardState();
}

class _ItemCardState extends State<ItemCard> {
  File? _selectedPhoto;
  File? _compressedPhoto;
  bool _isSubmitting = false;

  bool get hasSiteProviderMedia {
    var media = widget.item['media_from_siteprovider'];
    return media != null && (media is List ? media.isNotEmpty : true);
  }

  Future<void> _pickPhoto(ImageSource source) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source);
      if (pickedFile != null) {
        final File selectedPhoto = File(pickedFile.path);
        final File? compressedPhoto = await _compressImage(selectedPhoto);
        setState(() {
          _selectedPhoto = selectedPhoto;
          _compressedPhoto = compressedPhoto;
        });
      }
    } catch (e) {
      print("Error picking photo: $e");
    }
  }

  Future<File?> _compressImage(File file) async {
    try {
      final dir = await path_provider.getTemporaryDirectory();
      final targetPath = path.join(
          dir.absolute.path, "${DateTime.now().millisecondsSinceEpoch}.jpg");

      var result = await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: 88,
        rotate: 0,
      );

      if (result != null) {
        print("Uncompressed file size: ${file.lengthSync()}");
        print("Compressed file size: ${File(result.path).lengthSync()}");
        return File(result.path);
      }
      return null;
    } catch (e) {
      print("Error compressing image: $e");
      return null;
    }
  }

  void _showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_camera),
                title: Text('Take a photo'),
                onTap: () {
                  Navigator.pop(context);
                  _pickPhoto(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from gallery'),
                onTap: () {
                  Navigator.pop(context);
                  _pickPhoto(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _removePhoto() {
    setState(() {
      _selectedPhoto = null;
      _compressedPhoto = null;
    });
  }

  Future<void> _submitPhoto() async {
    if (_compressedPhoto == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a photo.')),
      );
      return;
    }

    setState(() {
      _isSubmitting = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('access_token');

      if (token == null) {
        throw Exception('Access token not found');
      }

      var request = http.MultipartRequest(
        'POST',
        Uri.parse('https://adocities.com/api/v1/siteprovider/upload-media'),
      );

      request.headers.addAll({
        'Authorization': 'Bearer $token',
        'Accept': 'application/json',
      });

      request.fields['order_id'] = widget.item['order_id'].toString();
      request.fields['item_id'] = widget.item['id'].toString();

      var file = await http.MultipartFile.fromPath(
        'media',
        _compressedPhoto!.path,
        filename: path.basename(_compressedPhoto!.path),
        contentType: MediaType('image', 'jpeg'),
      );
      request.files.add(file);

      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);

      final responseData = json.decode(response.body);
      if (responseData['status'] == 'success') {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Photo submitted successfully.')),
        );

        setState(() {
          _selectedPhoto = null;
          _compressedPhoto = null;
        });

        // Reload the entire page
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => SellerBooking()),
        );
      } else {
        throw Exception(responseData['message'] ?? 'Failed to submit photo');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to submit photo: $e')),
      );
    } finally {
      setState(() {
        _isSubmitting = false;
      });
    }
  }

  Future<void> _downloadImage(String imageUrl) async {
    try {
      // Request storage permission
      var status = await Permission.storage.request();
      if (status.isGranted) {
        // Show loading indicator
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Downloading image...')),
        );

        // Get the documents directory
        final directory = await getApplicationDocumentsDirectory();
        final fileName =
            'customer_image_${DateTime.now().millisecondsSinceEpoch}.jpg';
        final savePath = '${directory.path}/$fileName';

        // Download the file
        await Dio().download(imageUrl, savePath);

        // Verify if the file was downloaded successfully
        File downloadedFile = File(savePath);
        if (await downloadedFile.exists()) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Image saved to: $savePath')),
          );
        } else {
          throw Exception('Failed to save image');
        }
      } else {
        throw Exception('Storage permission denied');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to download image: $e')),
      );
      print('Failed to download image: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    widget.item['item_image'] ?? '',
                    height: 60,
                    width: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(Icons.error, size: 60);
                    },
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.item['item_name'] ?? 'N/A',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Amount: ₹${widget.item['amount']}',
                        style: TextStyle(color: Colors.grey[600]),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _buildMediaSection(
                      'Customer Media', widget.item['media_from_costumer']),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _buildMediaSection('Site Provider Media',
                      widget.item['media_from_siteprovider']),
                ),
              ],
            ),
            SizedBox(height: 12),
            if (_compressedPhoto != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Image.file(
                  _compressedPhoto!,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            if (!hasSiteProviderMedia)
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _isSubmitting
                          ? null
                          : (_compressedPhoto == null
                              ? _showPhotoOptions
                              : _submitPhoto),
                      child: _isSubmitting
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                valueColor:
                                    AlwaysStoppedAnimation<Color>(Colors.white),
                                strokeWidth: 2,
                              ),
                            )
                          : Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(_compressedPhoto == null
                                    ? Icons.add_a_photo
                                    : Icons.send),
                                SizedBox(width: 8),
                                Text(_compressedPhoto == null
                                    ? 'Add Photo'
                                    : 'Submit Photo'),
                              ],
                            ),
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            if (_compressedPhoto != null && !_isSubmitting)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: TextButton(
                  onPressed: _removePhoto,
                  child: Text('Remove Photo'),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaSection(String title, dynamic mediaData) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        SizedBox(height: 8),
        if (mediaData != null && mediaData is List && mediaData.isNotEmpty)
          Container(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: mediaData.length,
              itemBuilder: (context, index) {
                String mediaUrl = mediaData[index] is String
                    ? mediaData[index]
                    : mediaData[index]['url'];
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          mediaUrl,
                          fit: BoxFit.cover,
                          width: 120,
                          height: 120,
                          errorBuilder: (context, error, stackTrace) {
                            print('Error loading media: $error');
                            return Container(
                              width: 120,
                              height: 120,
                              color: Colors.grey[300],
                              child: Icon(Icons.error, color: Colors.grey[600]),
                            );
                          },
                        ),
                      ),
                      if (title == 'Customer Media')
                        Positioned(
                          right: 4,
                          bottom: 4,
                          child: InkWell(
                            onTap: () => _downloadImage(mediaUrl),
                            child: Container(
                              padding: EdgeInsets.all(4),
                              decoration: BoxDecoration(
                                color: Colors.black.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Icon(
                                Icons.download,
                                color: Colors.white,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          )
        else
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              title == 'Site Provider Media'
                  ? 'Not available yet'
                  : 'No image uploaded',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ),
      ],
    );
  }
}

class NoBookingsMessage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.event_busy,
            size: 64,
            color: Theme.of(context).colorScheme.secondary.withOpacity(0.5),
          ),
          const SizedBox(height: 24),
          Text(
            'No Bookings Yet',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: Theme.of(context).colorScheme.onBackground,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Your bookings will appear here',
            style: TextStyle(
              fontSize: 16,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class ShimmerBookingList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(16),
      itemCount: 3, // Show 3 shimmer items
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16),
          child: Shimmer.fromColors(
            baseColor: Colors.grey[300]!,
            highlightColor: Colors.grey[100]!,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  width: 200,
                  height: 20,
                  color: Colors.white,
                ),
                SizedBox(height: 8),
                Container(
                  width: 150,
                  height: 16,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
