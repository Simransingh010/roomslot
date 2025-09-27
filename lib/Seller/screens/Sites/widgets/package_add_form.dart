import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/SitePackageScreen/sites_package_Screen.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_package_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/city_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/district_request_model.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class PackageAddForm extends StatefulWidget {
  const PackageAddForm({super.key});

  @override
  State<PackageAddForm> createState() => _PackageAddFormState();
}

class _PackageAddFormState extends State<PackageAddForm> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  bool _isActive = true;
  bool _keepPremium = false;
  bool _status = true;

  String? selectedState;
  String? selectedDistrict;
  String? selectedCity;

  final BaseBloc _statesBloc = BaseBloc();
  final BaseBloc _districtBloc = BaseBloc();
  final BaseBloc _cityBloc = BaseBloc();

  @override
  void initState() {
    super.initState();
    _fetchStates();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _fetchStates() async {
    _statesBloc.add(GetStatesEvent());
  }

  Widget _buildTextField(TextEditingController controller, String label,
      {bool enabled = true}) {
    final dark = RHelperFunctions.isDarkMode(context);
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: dark ? Colors.white70 : Colors.grey),
        floatingLabelStyle: TextStyle(
            color: dark ? Colors.white : Theme.of(context).primaryColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[200],
        contentPadding: EdgeInsets.symmetric(vertical: 0, horizontal: 16),
      ),
      style: TextStyle(color: dark ? Colors.white : Colors.black),
      enabled: enabled,
      validator: (value) =>
          value?.isEmpty ?? true ? 'This field is required' : null,
      textCapitalization: TextCapitalization.sentences,
      onChanged: (value) {
        if (value.isNotEmpty) {
          final newValue = value[0].toUpperCase() + value.substring(1);
          if (newValue != value) {
            controller.value = controller.value.copyWith(
              text: newValue,
              selection: TextSelection.collapsed(offset: newValue.length),
            );
          }
        }
      },
    );
  }

  Widget _buildSwitchListTile(
      String title, bool value, Function(bool) onChanged) {
    final dark = RHelperFunctions.isDarkMode(context);
    return SwitchListTile(
      title: Text(title,
          style: TextStyle(color: dark ? Colors.white : Colors.black)),
      value: value,
      onChanged: onChanged,
      activeColor: Theme.of(context).primaryColor,
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return Scaffold(
      backgroundColor: dark ? Colors.grey[900] : Colors.white,
      appBar: AppBar(
        title: Text(
          'Add Package',
          style: TextStyle(
            fontSize: RSizes.md,
            color: dark ? Colors.white : Colors.black,
          ),
        ),
        backgroundColor: dark ? Colors.grey[800] : Colors.white,
        iconTheme: IconThemeData(color: dark ? Colors.white : Colors.black),
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => _statesBloc),
          BlocProvider(create: (context) => _districtBloc),
          BlocProvider(create: (context) => _cityBloc),
        ],
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(RSizes.defaultSpace),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildTextField(_nameController, "Name"),
                  SizedBox(height: RSizes.spaceBtwInputFields),

                  // State Dropdown
                  _buildStateDropdown(),
                  SizedBox(height: RSizes.spaceBtwInputFields),

                  // District Dropdown
                  _buildDistrictDropdown(),
                  SizedBox(height: RSizes.spaceBtwInputFields),

                  // City Dropdown
                  _buildCityDropdown(),
                  SizedBox(height: RSizes.spaceBtwInputFields),

                  // Grouped toggle buttons
                  _buildSwitchListTile('Active', _isActive, (value) {
                    setState(() => _isActive = value);
                  }),
                  _buildSwitchListTile('Keep Premium', _keepPremium, (value) {
                    setState(() => _keepPremium = value);
                  }),
                  _buildSwitchListTile('Status', _status, (value) {
                    setState(() => _status = value);
                  }),
                  SizedBox(height: RSizes.spaceBtwSections),

                  ElevatedButton(
                    onPressed: _submitForm,
                    child: Text('Submit',
                        style: TextStyle(
                            color: dark ? Colors.black : Colors.white)),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      backgroundColor:
                          dark ? Colors.white : Theme.of(context).primaryColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStateDropdown() {
    return BlocBuilder<BaseBloc, BaseState>(
      bloc: _statesBloc,
      builder: (context, state) {
        if (state is BaseLoadingState) {
          return Center(child: CircularProgressIndicator());
        } else if (state is GetStatesSuccessState) {
          final himachalPradesh = state.getStatesResponseModel.data!.firstWhere(
            (stateModel) =>
                stateModel.name?.toLowerCase() == 'himachal pradesh',
            orElse: () => state.getStatesResponseModel.data!.first,
          );

          selectedState = himachalPradesh.id.toString();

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
        if (state is BaseLoadingState && selectedDistrict == null) {
          return Center(child: CircularProgressIndicator());
        } else if (state is DistrictSuccessState || selectedDistrict != null) {
          List<dynamic> districts = state is DistrictSuccessState
              ? state.districtResponseModel.data!
              : [];
          return _buildDropdownField(
            label: 'District',
            value: selectedDistrict,
            items: districts,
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
        if (state is BaseLoadingState && selectedCity == null) {
          return Center(child: CircularProgressIndicator());
        } else if (state is CitySuccessState || selectedCity != null) {
          List<dynamic> cities =
              state is CitySuccessState ? state.cityResponseModel.data! : [];
          return _buildDropdownField(
            label: 'City',
            value: selectedCity,
            items: cities,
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

  Widget _buildDropdownField({
    required String label,
    required String? value,
    required List<dynamic> items,
    required Function(String?) onChanged,
  }) {
    final dark = RHelperFunctions.isDarkMode(context);

    return DropdownButtonFormField<String>(
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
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

  Future<void> _submitForm() async {
    print("Submitting form...");
    if (_formKey.currentState!.validate()) {
      print("Form validated successfully");
      final requestModel = {
        'name': _nameController.text,
        'inactive': _isActive ? "0" : "1",
        'keep_premium': _keepPremium ? "1" : "0",
        'approved': "Yes",
        'state_id': selectedState ?? '',
        'district_id': selectedDistrict ?? '',
        'city_id': selectedCity ?? '',
        'is_recommended': "0",
        'status': _status ? "Available" : "Unavailable",
      };

      print("Sending request with model: $requestModel");

      try {
        final prefs = await SharedPreferences.getInstance();
        final token = prefs.getString('access_token');

        if (token == null) {
          throw Exception('No access token found');
        }

        final response = await http.post(
          Uri.parse('https://adocities.com/api/v1/add_package'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: json.encode(requestModel),
        );

        if (response.statusCode == 200 || response.statusCode == 201) {
          final responseData = json.decode(response.body);
          print("API Response: $responseData");

          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Package added successfully'),
              behavior: SnackBarBehavior.floating,
            ),
          );

          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
              builder: (context) => CustomPackageScreen(
                packageName: responseData['package']['name'],
                packageId: responseData['package']['id'],
              ),
            ),
          );
        } else {
          throw Exception('Failed to add package');
        }
      } catch (e) {
        print("Error adding package: $e");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to add package: $e'),
            behavior: SnackBarBehavior.floating,
            backgroundColor: Colors.red,
          ),
        );
      }
    } else {
      print("Form validation failed");
    }
  }
}
