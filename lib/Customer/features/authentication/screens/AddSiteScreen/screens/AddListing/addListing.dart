// ignore: file_names
// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/widgets/successLoading.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AddListing extends StatefulWidget {
  final String itemType;
  final int itemId;

  const AddListing({
    Key? key,
    required this.itemType,
    required this.itemId,
  }) : super(key: key);

  @override
  // ignore: library_private_types_in_public_api
  _AddListingState createState() => _AddListingState();
}

class _AddListingState extends State<AddListing> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool keepPremium = true;
  bool sellPackageOnly = false;
  TextEditingController _priceController = TextEditingController();
  TextEditingController _monthsController = TextEditingController();
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    // Initialize the bloc here if needed
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: dark ? Colors.grey[900] : Colors.white,
        foregroundColor: dark ? Colors.white : Colors.black,
        actions: [
          TextButton(
            onPressed: _skipToLEDList,
            child: Text('Skip',
                style: TextStyle(
                    fontSize: RSizes.md,
                    color: Theme.of(context).primaryColor,
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
      body: buildBody(dark),
    );
  }

  void _skipToLEDList() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
          builder: (context) =>
              SellerBottomNavigationBar(selectedIndex: 1, initialTab: 'led')),
      (Route<dynamic> route) => false,
    );
  }

  Widget buildBody(bool dark) {
    return SingleChildScrollView(
      child: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildGreeting(dark),
              buildForm(dark),
              SizedBox(height: MediaQuery.of(context).size.height * 0.05),
              buildSubmitButton(dark),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildGreeting(bool dark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Almost Finished, Complete your Listing",
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: dark ? Colors.white : Colors.black,
              ),
        ),
        const SizedBox(height: 8.0),
      ],
    );
  }

  Widget buildForm(bool dark) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8.0),
          Text(
            "Monthly Sell Price",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: dark ? Colors.white : Colors.black,
                ),
          ),
          const SizedBox(height: 4.0),
          _buildTextField(
            _priceController,
            "Sell Price",
            Icons.currency_rupee,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter a sell price';
              }
              return null;
            },
            dark: dark,
          ),
          const SizedBox(height: 16.0),
          Text(
            "Number of Months",
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: dark ? Colors.white : Colors.black,
                ),
          ),
          const SizedBox(height: 4.0),
          _buildTextField(
            _monthsController,
            "Number of Months",
            Icons.calendar_today,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter the number of months';
              }
              return null;
            },
            dark: dark,
          ),
          const SizedBox(height: 16.0),
          buildToggleRow("Keep Premium", keepPremium, (value) {
            setState(() => keepPremium = value);
          }, dark),
          const SizedBox(height: 8.0),
          buildToggleRow("Sell Package Only", sellPackageOnly, (value) {
            setState(() => sellPackageOnly = value);
          }, dark),
        ],
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData prefixIcon,
      {String? Function(String?)? validator,
      bool enabled = true,
      required bool dark}) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle:
            TextStyle(color: dark ? Colors.grey[300] : Colors.grey[600]),
        floatingLabelStyle:
            TextStyle(color: dark ? Colors.white : Colors.black),
        prefixIcon: Icon(prefixIcon,
            size: 20, color: dark ? Colors.white70 : Colors.black54),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[200],
        contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
      ),
      validator: validator,
      enabled: enabled,
      keyboardType: TextInputType.number,
      style: TextStyle(color: dark ? Colors.white : Colors.black),
    );
  }

  Widget buildToggleRow(
      String label, bool value, Function(bool) onChanged, bool dark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: dark ? Colors.white : Colors.black,
              ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.blue,
        ),
      ],
    );
  }

  Future<void> _submitForm() async {
    print('Starting form submission');
    if (_formKey.currentState!.validate()) {
      print('Form validation passed');
      setState(() => _isLoading = true);
      print('Set loading state to true');

      try {
        print('Attempting to get SharedPreferences');
        final prefs = await SharedPreferences.getInstance();
        final accessToken = prefs.getString('access_token') ?? '';
        print(
            'Access token retrieved: ${accessToken.isNotEmpty ? 'Token present' : 'Token missing'}');

        final requestBody = {
          'item_type': 'explore_led_screen',
          'no_month': _monthsController.text,
          'price': _priceController.text,
          'keep_premium': keepPremium ? '1' : '0',
          'item_id': widget.itemId.toString(),
          'sell_package_only': sellPackageOnly ? '1' : '0',
        };
        print('Request body prepared: $requestBody');

        print('Sending POST request to API');
        final response = await http.post(
          Uri.parse('https://adocities.com/api/v1/add_price'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $accessToken',
          },
          body: jsonEncode(requestBody),
        );
        print('API response received. Status code: ${response.statusCode}');

        if (response.statusCode == 200 || response.statusCode == 201) {
          final responseData = jsonDecode(response.body);
          print('API Response: $responseData');

          print('Showing success toast');
          Fluttertoast.showToast(
            msg: responseData['message'] ?? "Price added successfully!",
            toastLength: Toast.LENGTH_SHORT,
          );

          print('Navigating to SuccessLoading screen');
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => SuccessLoading(screenType: 'LED'),
            ),
            (Route<dynamic> route) => false,
          );
        } else {
          print('API request failed with status code: ${response.statusCode}');
          print('Response body: ${response.body}');
          throw Exception('Failed to add price: ${response.statusCode}');
        }
      } catch (e) {
        print('Error caught: $e');
        print('Stack trace: ${StackTrace.current}');
        Fluttertoast.showToast(
          msg: "Error: Failed to add price - $e",
          toastLength: Toast.LENGTH_LONG,
        );
      } finally {
        print('Setting loading state to false');
        setState(() => _isLoading = false);
      }
    } else {
      print('Form validation failed');
      Fluttertoast.showToast(
        msg: "Please fill all required fields",
        toastLength: Toast.LENGTH_SHORT,
      );
    }
  }

  Widget buildSubmitButton(bool dark) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: SizedBox(
        width: double.infinity,
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: dark
                  ? [Colors.blue.shade900, Colors.blue.shade700]
                  : [Colors.blue.shade800, Colors.blue.shade200],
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
            onPressed: _isLoading ? null : _submitForm,
            child: _isLoading
                ? CircularProgressIndicator(color: Colors.white)
                : Text(
                    "Submit",
                    style: TextStyle(color: Colors.white),
                  ),
          ),
        ),
      ),
    );
  }
}
