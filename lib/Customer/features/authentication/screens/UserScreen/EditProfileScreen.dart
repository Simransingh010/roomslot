import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/UserScreen/HelpNSupport/HelpNSupport.dart';
import 'package:hill_quest/data/remote_service/models/request_models/update_user_profile_request_model.dart';
import 'package:hill_quest/utils/constants/image_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_pdf/pdf.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:path_provider/path_provider.dart';
import 'package:hill_quest/data/remote_service/models/request_models/city_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/district_request_model.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final TextEditingController _textStateController =
      TextEditingController(text: "");
  final TextEditingController _textCityController =
      TextEditingController(text: "");
  final TextEditingController _textDistrictController =
      TextEditingController(text: "");
  final TextEditingController _textAddressController =
      TextEditingController(text: "");
  final TextEditingController _textDobController =
      TextEditingController(text: ""); // Added DOB controller
  final TextEditingController _textGenderController =
      TextEditingController(text: "");

  String? _selectedImagePath;
  List<File> _imageFileList = [];
  File? _selectedPdfFile;
  String? dob;
  File? file;

  String? _photoError;
  String? _aadharError;

  String _userName = "";
  String _userPhone = "";
  String _userEmail = "";
  String _userAddress = "";
  String _userState = "";
  String _userDistrict = "";
  String _userCity = "";
  String _userGender = "";
  String _userDateOfBirth = "";
  String _userPhotoUrl = "";
  String _userAdharCardUrl = "";

  String? _bearerToken;
  bool _isLoading = false;

  BaseBloc _statesBloc = BaseBloc();
  BaseBloc _districtBloc = BaseBloc();
  BaseBloc _cityBloc = BaseBloc();
  String? selectedState;
  String? selectedDistrict;
  String? selectedCity;

  int _requiredPhotoCount = 1; // Default to 1 photo
  List<File> _selectedPhotos = [];

  @override
  void initState() {
    super.initState();
    _loadBearerToken().then((_) {
      _fetchUserData();
      _fetchStates();
    });
  }

  Future<void> _loadBearerToken() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _bearerToken = prefs.getString('access_token');
    });
  }

  Future<void> _fetchUserData() async {
    if (_bearerToken == null) {
      print('Bearer token is null. Unable to fetch user data.');
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await http.get(
        Uri.parse('https://adocities.com/api/v1/site-provider/profile'),
        headers: {
          'Authorization': 'Bearer $_bearerToken',
          'Accept': 'application/json',
        },
      );

      print('Response status: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        if (responseData['status'] == 'success') {
          final data = responseData['data'];
          setState(() {
            _userName = data['name'] ?? '';
            _userPhone = data['phone_number'] ?? '';
            _userEmail = data['email'] ?? '';
            _userAddress = data['address'] ?? '';
            _userState = data['state'] ?? '';
            _userDistrict = data['district'] ?? '';
            _userCity = data['city'] ?? '';
            _userGender = data['gender'] ?? '';
            _userDateOfBirth = data['date_of_birth'] ?? '';
            _userPhotoUrl = data['photo'] ?? '';
            _userAdharCardUrl = data['adhar_card'] ?? '';

            _textStateController.text = _userState;
            _textCityController.text = _userCity;
            _textDistrictController.text = _userDistrict;
            _textAddressController.text = _userAddress;
            _textDobController.text = _userDateOfBirth;
            _textGenderController.text = _userGender;
          });
        } else {
          print('API returned an error: ${responseData['message']}');
        }
      } else {
        print('Failed to load user data. Status code: ${response.statusCode}');
        print('Response body: ${response.body}');
      }
    } catch (e) {
      print('Exception occurred while fetching user data: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchStates() async {
    _statesBloc.add(GetStatesEvent());
  }

  bool _isFormValid() {
    bool isValid = true;

    if (_selectedImagePath == null) {
      _photoError = 'Please select a profile picture';
      isValid = false;
    } else {
      _photoError = null;
    }

    if (_selectedPdfFile == null) {
      _aadharError = 'Please add your Aadhar Card';
      isValid = false;
    } else {
      _aadharError = null;
    }

    return isValid;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dark = RHelperFunctions.isDarkMode(context);

    return BlocProvider(
      create: (context) => BaseBloc(),
      child: Scaffold(
        backgroundColor: dark ? Colors.grey[900] : Colors.grey[50],
        body: CustomScrollView(
          slivers: [
            // Modern App Bar with Profile Image
            SliverAppBar(
              expandedHeight: 240,
              pinned: true,
              backgroundColor: theme.primaryColor,
              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Gradient Background
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            theme.primaryColor,
                            theme.primaryColor.withOpacity(0.8),
                          ],
                        ),
                      ),
                    ),
                    // Profile Image and Name
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _buildProfileImage(),
                        const SizedBox(height: 16),
                        Text(
                          _userName,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Main Content
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Personal Information Card
                    _buildSectionCard(
                      'Personal Information',
                      Column(
                        children: [
                          _buildInfoTile(Icons.phone, 'Phone', _userPhone),
                          _buildInfoTile(Icons.email, 'Email', _userEmail),
                          _buildDateField(),
                          _buildGenderField(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Location Information Card
                    _buildSectionCard(
                      'Location',
                      Column(
                        children: [
                          _buildStateDropdown(),
                          const SizedBox(height: 16),
                          _buildDistrictDropdown(),
                          const SizedBox(height: 16),
                          _buildCityDropdown(),
                          const SizedBox(height: 16),
                          _buildAddressField(),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Documents Card
                    _buildSectionCard(
                      'Documents',
                      _buildAadharCardSection(),
                    ),

                    const SizedBox(height: 24),

                    // Action Buttons
                    _buildActionButtons(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, Widget content) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            content,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).primaryColor),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              // Existing save logic
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Save Changes',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => Get.to(() => HelpNSupport()),
            style: OutlinedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Help & Support',
              style: TextStyle(fontSize: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileImage() {
    return Center(
      child: GestureDetector(
        onTap: _showImagePickerOptions,
        child: Stack(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: _selectedImagePath != null
                  ? FileImage(File(_selectedImagePath!))
                  : (_userPhotoUrl.isNotEmpty
                      ? NetworkImage('$_userPhotoUrl')
                      : NetworkImage(RImages.profileImage)) as ImageProvider,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Theme.of(context).primaryColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.edit, color: Colors.white, size: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showImagePickerOptions() {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from Gallery'),
                onTap: () {
                  _getImage(ImageSource.gallery);
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_camera),
                title: Text('Take a Photo'),
                onTap: () {
                  _getImage(ImageSource.camera);
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _getImage(ImageSource source) async {
    print("Starting _getImage function with source: $source");
    final picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(source: source);
      print("Image picked: ${pickedFile?.path}");

      if (pickedFile != null) {
        setState(() {
          _selectedPhotos.add(File(pickedFile.path));
          print("Photo added. Total photos: ${_selectedPhotos.length}");
        });

        if (_selectedPhotos.length == _requiredPhotoCount) {
          await _convertImagesToPDF(context);
        }
      } else {
        print("No image selected");
      }
    } catch (e) {
      print("Error in _getImage: $e");
    }
  }

  Future<void> _convertImagesToPDF(BuildContext ctx) async {
    print("Starting PDF conversion process");
    if (_selectedPhotos.isEmpty) {
      print("No photos selected");
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(content: Text('No photos selected')),
      );
      return;
    }

    PdfDocument document = PdfDocument();
    print("PDF document created");

    for (int i = 0; i < _selectedPhotos.length; i++) {
      print("Processing image $i");
      PdfPage page = document.pages.add();
      print("Page added to PDF");
      PdfImage image = PdfBitmap(await _selectedPhotos[i].readAsBytes());
      print("Image converted to PdfImage");
      page.graphics.drawImage(
        image,
        Rect.fromLTWH(0, 0, page.size.width, page.size.height),
      );
      print("Image drawn on PDF page");
    }

    print("Saving PDF document");
    List<int> bytes = await document.save();
    print("PDF saved, byte length: ${bytes.length}");
    document.dispose();
    print("PDF document disposed");

    Directory? directory = await getApplicationDocumentsDirectory();
    String path = directory.path;
    print("Application documents directory path: $path");
    File pdfFile = File('$path/AadharCard.pdf');
    await pdfFile.writeAsBytes(bytes, flush: true);
    print("PDF file written to: ${pdfFile.path}");

    setState(() {
      _selectedPdfFile = pdfFile;
      _selectedPhotos.clear(); // Clear the selected photos after PDF creation
    });
    print("_selectedPdfFile updated: ${_selectedPdfFile?.path}");

    ScaffoldMessenger.of(ctx).showSnackBar(
      SnackBar(content: Text('Aadhar Card PDF created successfully')),
    );
    print("Success message shown to user");
  }

  Widget _buildInfoSection(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        title,
        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildReadOnlyField(String label, String value, IconData prefixIcon) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(prefixIcon, size: 20, color: Theme.of(context).primaryColor),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: TextStyle(fontSize: 12, color: Colors.grey)),
                Text(value, style: TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData prefixIcon,
      {String? Function(String?)? validator,
      bool isMultiline = false,
      bool isReadOnly = false,
      VoidCallback? onTap,
      required InputDecoration Function(
              {required String hintText, String? labelText})
          inputDecoration}) {
    return TextFormField(
      controller: controller,
      decoration: inputDecoration(
        hintText: 'Enter $label',
        labelText: label,
      ).copyWith(
        prefixIcon:
            Icon(prefixIcon, size: 20, color: Theme.of(context).primaryColor),
      ),
      validator: validator,
      maxLines: isMultiline ? null : 1,
      minLines: isMultiline ? 3 : 1,
      keyboardType: isMultiline ? TextInputType.multiline : TextInputType.text,
      style: TextStyle(
          color: RHelperFunctions.isDarkMode(context)
              ? Colors.white
              : Colors.black),
      readOnly: isReadOnly,
      onTap: onTap,
    );
  }

  Widget _buildAadharCardSection() {
    final dark = RHelperFunctions.isDarkMode(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Aadhar Card',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 20),
        DropdownButtonFormField<int>(
          decoration: InputDecoration(
            labelText: 'Number of Aadhar Card Images',
            border: OutlineInputBorder(),
          ),
          value: _requiredPhotoCount,
          items: [1, 2].map((int value) {
            return DropdownMenuItem<int>(
              value: value,
              child: Text('$value ${value == 1 ? 'Image' : 'Images'}'),
            );
          }).toList(),
          onChanged: (int? newValue) {
            setState(() {
              _requiredPhotoCount = newValue!;
            });
          },
        ),
        SizedBox(height: 20),
        GestureDetector(
          onTap: _showAadharOptions,
          child: Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: dark ? Colors.grey[800] : Colors.grey[200],
            ),
            child: _selectedPdfFile != null
                ? Column(
                    children: [
                      Expanded(
                        child: PDFView(
                          filePath: _selectedPdfFile!.path,
                          enableSwipe: true,
                          swipeHorizontal: true,
                          autoSpacing: false,
                          pageFling: false,
                          pageSnap: true,
                          defaultPage: 0,
                          fitPolicy: FitPolicy.BOTH,
                          preventLinkNavigation: false,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text('Aadhar Card PDF Created',
                            style: TextStyle(fontSize: 16)),
                      ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.upload_file, size: 40),
                      SizedBox(height: 8),
                      Text('Tap to add Aadhar Card'),
                    ],
                  ),
          ),
        ),
        if (_aadharError != null)
          Padding(
            padding: const EdgeInsets.only(top: 8.0),
            child: Text(
              _aadharError!,
              style: TextStyle(color: Colors.red),
            ),
          ),
      ],
    );
  }

  void _showAadharOptions() {
    print("Showing Aadhar options");
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: Icon(Icons.camera_alt),
                title:
                    Text('Take Picture${_requiredPhotoCount > 1 ? 's' : ''}'),
                onTap: () {
                  print("Take Picture option selected");
                  Navigator.pop(context);
                  _getImages(ImageSource.camera);
                },
              ),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from Gallery'),
                onTap: () {
                  print("Choose from Gallery option selected");
                  Navigator.pop(context);
                  _getImages(ImageSource.gallery);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _getImages(ImageSource source) async {
    print("Starting _getImages function with source: $source");
    final picker = ImagePicker();
    _selectedPhotos.clear(); // Clear previously selected photos

    try {
      for (int i = 0; i < _requiredPhotoCount; i++) {
        final XFile? pickedFile = await picker.pickImage(source: source);
        if (pickedFile != null) {
          _selectedPhotos.add(File(pickedFile.path));
          print("Photo ${i + 1} added. Path: ${pickedFile.path}");
        } else {
          print("No image selected for photo ${i + 1}");
          return; // Exit if user cancels selection
        }
      }

      if (_selectedPhotos.length == _requiredPhotoCount) {
        await _convertImagesToPDF(context);
      }
    } catch (e) {
      print("Error in _getImages: $e");
    }
  }

  Widget _buildStateDropdown() {
    return BlocBuilder<BaseBloc, BaseState>(
      bloc: _statesBloc,
      builder: (context, state) {
        if (state is BaseLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is GetStatesSuccessState) {
          // Find Himachal Pradesh in the list of states
          final himachalPradesh = state.getStatesResponseModel.data!.firstWhere(
            (stateModel) =>
                stateModel.name?.toLowerCase() == 'himachal pradesh',
            orElse: () => state.getStatesResponseModel.data!.first,
          );

          // Set the selected state to Himachal Pradesh
          selectedState = himachalPradesh.id.toString();

          // Fetch districts for Himachal Pradesh
          _districtBloc.add(DistrictEvent(
            districtRequestModel: DistrictRequestModel(stateId: selectedState),
          ));

          return _buildDropdownField(
            label: 'State',
            value: selectedState,
            items: [himachalPradesh],
            onChanged: (newValue) {}, // Disable changing the state
          );
        } else {
          return Container();
        }
      },
    );
  }

  Widget _buildDistrictDropdown() {
    return BlocBuilder<BaseBloc, BaseState>(
      bloc: _districtBloc,
      builder: (context, state) {
        if (state is BaseLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is DistrictSuccessState || selectedDistrict != null) {
          return _buildDropdownField(
            label: 'District',
            value: selectedDistrict,
            items: state is DistrictSuccessState
                ? state.districtResponseModel.data!
                : [],
            onChanged: (newValue) {
              if (newValue != selectedDistrict) {
                setState(() {
                  selectedDistrict = newValue;
                  selectedCity = null;
                });
                if (newValue != null) {
                  _cityBloc.add(CityEvent(
                    cityRequestModel: CityRequestModel(districtId: newValue),
                  ));
                }
              }
            },
          );
        } else {
          return Container();
        }
      },
    );
  }

  Widget _buildCityDropdown() {
    return BlocBuilder<BaseBloc, BaseState>(
      bloc: _cityBloc,
      builder: (context, state) {
        if (state is BaseLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is CitySuccessState) {
          return _buildDropdownField(
            label: 'City',
            value: selectedCity,
            items: state.cityResponseModel.data!,
            onChanged: (newValue) {
              setState(() {
                selectedCity = newValue;
              });
            },
          );
        } else {
          return Container();
        }
      },
    );
  }

  Widget _buildCurrentLocationInfo() {
    return Container(
      padding: EdgeInsets.all(16),
      margin: EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).primaryColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Current Location',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Theme.of(context).primaryColor,
            ),
          ),
          SizedBox(height: 8),
          _buildLocationItem('State', _userState),
          _buildLocationItem('District', _userDistrict),
          _buildLocationItem('City', _userCity),
        ],
      ),
    );
  }

  Widget _buildLocationItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: Text(
              value.isNotEmpty ? value : 'Not set',
              style: TextStyle(
                color: value.isNotEmpty ? null : Colors.grey,
                fontStyle:
                    value.isNotEmpty ? FontStyle.normal : FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<dynamic> items,
    required Function(String?) onChanged,
  }) {
    final dark = RHelperFunctions.isDarkMode(context);

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        hintText: 'Select $label',
        labelText: label,
        hintStyle: TextStyle(color: dark ? Colors.grey[400] : Colors.grey[600]),
        labelStyle:
            TextStyle(color: dark ? Colors.grey[300] : Colors.grey[700]),
        floatingLabelStyle:
            TextStyle(color: dark ? Colors.white : Colors.black),
        contentPadding: EdgeInsets.symmetric(vertical: 16, horizontal: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
              BorderSide(color: dark ? Colors.grey[700]! : Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide:
              BorderSide(color: dark ? Colors.grey[700]! : Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Theme.of(context).primaryColor),
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[100],
      ),
      value: value,
      style: TextStyle(color: dark ? Colors.white : Colors.black),
      dropdownColor: dark ? Colors.grey[800] : Colors.white,
      onChanged: onChanged,
      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item.id.toString(),
          child: Text(
            item.name ?? "",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildAddressField() {
    final dark = RHelperFunctions.isDarkMode(context);

    return TextFormField(
      controller: _textAddressController,
      maxLines: 3,
      decoration: InputDecoration(
        labelText: 'Address',
        hintText: 'Enter your full address',
        alignLabelWithHint: true,
        prefixIcon: Icon(
          Icons.location_on_outlined,
          color: Theme.of(context).primaryColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: dark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: dark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
          ),
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[100],
      ),
      style: TextStyle(
        color: dark ? Colors.white : Colors.black,
      ),
    );
  }

  Widget _buildDateField() {
    final dark = RHelperFunctions.isDarkMode(context);

    return TextFormField(
      controller: _textDobController,
      readOnly: true,
      onTap: () async {
        final DateTime? picked = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
          builder: (context, child) {
            return Theme(
              data: Theme.of(context).copyWith(
                colorScheme: ColorScheme.light(
                  primary: Theme.of(context).primaryColor,
                ),
              ),
              child: child!,
            );
          },
        );

        if (picked != null) {
          setState(() {
            _textDobController.text = DateFormat('yyyy-MM-dd').format(picked);
          });
        }
      },
      decoration: InputDecoration(
        labelText: 'Date of Birth',
        hintText: 'Select your date of birth',
        prefixIcon: Icon(
          Icons.calendar_today,
          color: Theme.of(context).primaryColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: dark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: dark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
          ),
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[100],
      ),
      style: TextStyle(
        color: dark ? Colors.white : Colors.black,
      ),
    );
  }

  Widget _buildGenderField() {
    final dark = RHelperFunctions.isDarkMode(context);

    // Define gender options as constants to ensure consistency
    const genderOptions = ['Male', 'Female', 'Other'];

    // Normalize the current value to match the options case
    String? normalizedValue = _textGenderController.text.isEmpty
        ? null
        : genderOptions.firstWhere(
            (gender) =>
                gender.toLowerCase() ==
                _textGenderController.text.toLowerCase(),
            orElse: () => genderOptions[0]);

    return DropdownButtonFormField<String>(
      value: normalizedValue,
      decoration: InputDecoration(
        labelText: 'Gender',
        hintText: 'Select your gender',
        prefixIcon: Icon(
          Icons.person_outline,
          color: Theme.of(context).primaryColor,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: dark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: dark ? Colors.grey[700]! : Colors.grey[300]!,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Theme.of(context).primaryColor,
          ),
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[100],
      ),
      style: TextStyle(
        color: dark ? Colors.white : Colors.black,
      ),
      dropdownColor: dark ? Colors.grey[800] : Colors.white,
      items: genderOptions.map((String gender) {
        return DropdownMenuItem<String>(
          value: gender,
          child: Text(
            gender,
            style: TextStyle(
              color: dark ? Colors.white : Colors.black,
            ),
          ),
        );
      }).toList(),
      onChanged: (String? newValue) {
        if (newValue != null) {
          setState(() {
            _textGenderController.text = newValue;
          });
        }
      },
    );
  }
}
