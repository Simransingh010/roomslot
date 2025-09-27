// ignore: file_names
// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/AddSiteScreen/screens/AddListing/widgets/successLoading.dart';
import 'package:hill_quest/data/remote_service/models/request_models/price_request_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';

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
  final BaseBloc _priceBloc = BaseBloc();
  bool keepPremium = true;
  bool sellPackageOnly = false;
  TextEditingController _priceController = TextEditingController();
  TextEditingController _monthsController = TextEditingController();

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

  Widget buildSubmitButton(bool dark) {
    return BlocConsumer<BaseBloc, BaseState>(
      bloc: _priceBloc,
      listener: (context, state) {
        if (state is GetPriceSuccessState) {
          // Handle successful price submission
          Fluttertoast.showToast(
            msg: "Price added successfully!",
            toastLength: Toast.LENGTH_SHORT,
          );
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => SuccessLoading(
                screenType: 'LED',
              ),
            ),
            (Route<dynamic> route) => false,
          );
        } else if (state is BaseErrorState) {
          // Handle error state
          Fluttertoast.showToast(
            msg: "Error: ${state.message}",
            toastLength: Toast.LENGTH_LONG,
          );
        }
      },
      builder: (context, state) {
        if (state is BaseLoadingState) {
          return Center(
            child: CircularProgressIndicator(
              color: dark ? Colors.white : Colors.blue,
            ),
          );
        }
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
                onPressed: () {
                  print("HII");
                  if (_formKey.currentState!.validate()) {
                    print("IM Here");
                    // Form is valid, proceed with submission
                    final priceRequestModel = PriceRequestModel(
                      itemId: widget.itemId.toString(),
                      itemType: widget.itemType.toString(),
                      // itemType: "explore_led_screen",
                      noMonth: _monthsController.text.toString(),
                      price: _priceController.text.toString(),
                      keepPremium: keepPremium == true ? "1" : "0",
                      sellPackageOnly: sellPackageOnly == true ? "1" : "0",
                    );
                    print(
                        "Items: ${widget.itemId}, ${widget.itemType}, ${_monthsController.text}, ${_priceController.text}, ${keepPremium}, ${sellPackageOnly}");
                    _priceBloc.add(
                        GetPriceEvents(priceRequestModel: priceRequestModel));
                    print("Model Added");
                  } else {
                    // Form is not valid, show error message or handle accordingly
                    Fluttertoast.showToast(
                      msg: "Please fill all required fields",
                      toastLength: Toast.LENGTH_SHORT,
                    );
                  }
                },
                child: Text(
                  "Submit",
                  style: TextStyle(color: dark ? Colors.white : Colors.white),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
