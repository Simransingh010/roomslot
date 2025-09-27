import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Seller/screens/AddSiteScreen/screens/AddSalientFeatures/HoardingAddSalientFeatures.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_hoarding_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/city_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/district_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_hoarding_response_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/common.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'dart:developer' as developer;
import 'package:geocoding/geocoding.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site Data Screen/widgets/simple_map_selector.dart';
import 'package:latlong2/latlong.dart';

class HoardingForm extends StatefulWidget {
  const HoardingForm({Key? key}) : super(key: key);

  @override
  _HoardingFormState createState() => _HoardingFormState();
}

class _HoardingFormState extends State<HoardingForm> {
  final BaseBloc _addHoardingBloc = BaseBloc();
  final BaseBloc _statesBloc = BaseBloc();
  final BaseBloc _districtBloc = BaseBloc();
  final BaseBloc _cityBloc = BaseBloc();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AddHoardingResponseModel? addHoardingResponseModel;

  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();

  // DateTime? _startDate;
  // DateTime? _endDate;
  String _type = 'lighting';
  bool _isLocationFetched = false;

  String? selectedState;
  String? selectedDistrict;
  String? selectedCity;

  @override
  void initState() {
    super.initState();
    _widthController.addListener(_calculateArea);
    _lengthController.addListener(_calculateArea);
    _fillLocationData();
    _fetchStates();
  }

  @override
  void dispose() {
    _widthController.removeListener(_calculateArea);
    _lengthController.removeListener(_calculateArea);
    super.dispose();
  }

  void _calculateArea() {
    if (_widthController.text.isNotEmpty && _lengthController.text.isNotEmpty) {
      try {
        double width = double.parse(_widthController.text);
        double length = double.parse(_lengthController.text);
        double area = width * length;
        setState(() {
          _areaController.text = area.toStringAsFixed(2);
        });
      } catch (e) {
        setState(() {
          _areaController.text = '';
        });
      }
    } else {
      setState(() {
        _areaController.text = '';
      });
    }
  }

  Future<void> _fillLocationData() async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10.0,
                  offset: const Offset(0.0, 10.0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  'Select Location Method',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 24),
                Text(
                  'How would you like to set the location?',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton.icon(
                      icon: Icon(Icons.my_location),
                      label: Text('Current'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                        _getAutomaticLocation();
                      },
                    ),
                    ElevatedButton.icon(
                      icon: Icon(Icons.map),
                      label: Text('Manual'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).primaryColor,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding:
                            EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      ),
                      onPressed: () {
                        Navigator.of(context).pop();
                        _showMapPicker();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _getAutomaticLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _longitudeController.text = position.longitude.toString();
        _latitudeController.text = position.latitude.toString();
        _isLocationFetched = true;
      });

      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark placemark = placemarks[0];
        String address =
            '${placemark.subLocality} ${placemark.locality} ${placemark.administrativeArea} ${placemark.country}';

        setState(() {
          _locationController.text = address;
          Common.currentAddress = address;
        });
      }
    } catch (e) {
      developer.log('Error getting location details: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(
                'Error getting location. Please try again or select manually.')),
      );
    }
  }

  void _showMapPicker() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width * 0.99,
            child: MapSelector(
              onPositionSelected: (LatLng position, String address) {
                setState(() {
                  _longitudeController.text = position.longitude.toString();
                  _latitudeController.text = position.latitude.toString();
                  _locationController.text = address;
                  _isLocationFetched = true;
                });
                Navigator.of(context).pop();
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _fetchStates() async {
    _statesBloc.add(GetStatesEvent());
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: dark ? Colors.grey[900] : Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
        title: Text(
          "Add Hoarding",
          style: TextStyle(
              color: Theme.of(context).primaryColor, fontSize: RSizes.lg),
        ),
        centerTitle: true,
      ),
      body: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => _addHoardingBloc),
          BlocProvider(create: (context) => _statesBloc),
          BlocProvider(create: (context) => _districtBloc),
          BlocProvider(create: (context) => _cityBloc),
        ],
        child: BlocConsumer<BaseBloc, BaseState>(
          listener: (context, state) {
            if (state is AddHoardingSuccessState) {
              developer.log('AddHoardingSuccessState received');
              developer.log(
                  'Response data: ${state.addHoardingResponseModel.toJson()}');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text('Hoarding added successfully'),
                    backgroundColor: Colors.green),
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => HoardingAddSalientFeatures(
                    hoardingId:
                        state.addHoardingResponseModel.data.id.toString(),
                    itemType: state.addHoardingResponseModel.data.itemType,
                  ),
                ),
              );
            } else if (state is BaseErrorState) {
              developer.log('BaseErrorState received');
              developer.log('Error message: ${state.message}');
              // developer.log('Error details: ${state.error}');
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Error: ${state.message}')),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTextFormField(
                          _titleController, 'Title', 'Enter Title'),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      DropdownButtonFormField<String>(
                        decoration: _inputDecoration(
                            hintText: 'Select Type', labelText: 'Type'),
                        value: _type,
                        items: ['lighting', 'nonlighting'].map((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          setState(() {
                            _type = newValue!;
                          });
                        },
                        validator: (value) =>
                            value == null ? 'Please select a type' : null,
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      Row(
                        children: [
                          Expanded(
                              child: _buildTextFormField(
                                  _widthController, 'Width (ft)', 'Width',
                                  keyboardType: TextInputType.number)),
                          SizedBox(width: 10),
                          Expanded(
                              child: _buildTextFormField(
                                  _lengthController, 'Length (ft)', 'Length',
                                  keyboardType: TextInputType.number)),
                        ],
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      _buildTextFormField(
                          _areaController, 'Area (sqft)', 'Area (sqft)',
                          readOnly: true),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      TextFormField(
                        onTap: _fillLocationData,
                        controller: _locationController,
                        decoration: _inputDecoration(
                          hintText: 'Service Location',
                          labelText: 'Location',
                        ).copyWith(
                          suffixIcon: IconButton(
                            icon: Icon(Icons.location_on),
                            onPressed: _fillLocationData,
                          ),
                        ),
                        validator: (value) => value?.isEmpty ?? true
                            ? 'Location is required'
                            : null,
                        readOnly: true,
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _longitudeController,
                              decoration: _inputDecoration(
                                  hintText: 'Longitude',
                                  labelText: 'Longitude'),
                              keyboardType: TextInputType.number,
                              enabled: !_isLocationFetched,
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _latitudeController,
                              decoration: _inputDecoration(
                                  hintText: 'Latitude', labelText: 'Latitude'),
                              keyboardType: TextInputType.number,
                              enabled: !_isLocationFetched,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      StatefulBuilder(
                        builder: (BuildContext context, StateSetter setState) {
                          return Column(
                            children: [
                              _buildStateDropdown(),
                              SizedBox(height: RSizes.spaceBtwInputFields),
                              _buildDistrictDropdown(),
                              SizedBox(height: RSizes.spaceBtwInputFields),
                              _buildCityDropdown(),
                            ],
                          );
                        },
                      ),
                      SizedBox(
                          height: MediaQuery.of(context).size.height * 0.05),
                      ElevatedButton(
                        onPressed: state is BaseLoadingState
                            ? null
                            : () => _submitForm(context),
                        child: state is BaseLoadingState
                            ? SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      dark ? Colors.black : Colors.white),
                                ),
                              )
                            : Text('Submit and Continue'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(double.infinity, 50),
                          backgroundColor: Colors.blue.shade800,
                          foregroundColor: dark ? Colors.black : Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildTextFormField(
      TextEditingController controller, String label, String hint,
      {bool readOnly = false,
      bool enabled = true,
      TextInputType? keyboardType}) {
    return TextFormField(
      controller: controller,
      decoration: _inputDecoration(hintText: hint, labelText: label),
      validator: (value) =>
          value?.isEmpty ?? true ? '$label is required' : null,
      readOnly: readOnly,
      enabled: enabled,
      keyboardType: keyboardType,
    );
  }

  Widget _buildDateField(
      TextEditingController controller, String label, VoidCallback onTap) {
    return TextFormField(
      controller: controller,
      decoration: _inputDecoration(hintText: label, labelText: label),
      readOnly: true,
      onTap: onTap,
      validator: (value) =>
          value?.isEmpty ?? true ? '$label is required' : null,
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
      decoration: _inputDecoration(hintText: 'Select $label', labelText: label),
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

  InputDecoration _inputDecoration(
      {required String hintText, String? labelText}) {
    final dark = RHelperFunctions.isDarkMode(context);
    return InputDecoration(
      hintText: hintText,
      labelText: labelText,
      hintStyle: TextStyle(color: dark ? Colors.grey[400] : Colors.grey[600]),
      labelStyle: TextStyle(color: dark ? Colors.grey[300] : Colors.grey[700]),
      floatingLabelStyle: TextStyle(color: dark ? Colors.white : Colors.black),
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
    );
  }

  void _submitForm(BuildContext context) {
    developer.log('Starting form submission');
    if (_formKey.currentState?.validate() ?? false) {
      developer.log('Form validation passed');
      final addHoardingRequestModel = AddHoardingRequestModel(
        title: _titleController.text,
        width_size: _widthController.text,
        length_size: _lengthController.text,
        area_sqft: _areaController.text,
        service_location: _locationController.text,
        longitude: _longitudeController.text,
        latitude: _latitudeController.text,
        state_id: selectedState ?? '',
        // selectedState ?? '',
        district_id: selectedDistrict ?? '',
        // selectedDistrict ?? '',
        city_id: selectedCity ?? '',
        // selectedCity ?? '',
        type: _type,
      );

      developer
          .log('AddHoardingRequestModel created: ${addHoardingRequestModel}');

      context.read<BaseBloc>().add(
            AddHoardingEvents(addHoardingRequestModel: addHoardingRequestModel),
          );
      developer.log('AddHoardingEvents added to BaseBloc');
    } else {
      developer.log('Form validation failed');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill all required fields')),
      );
    }
  }
}
