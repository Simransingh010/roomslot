import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:fluttertoast/fluttertoast.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site%20Data%20Screen/widgets/simple_map_selector.dart';
import 'package:hill_quest/Seller/screens/AddSiteScreen/screens/AddSalientFeatures/LedAddSalientFeatures.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_led_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/city_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/district_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_led_response_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/common.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart'; // Import for reverse geocoding
import 'package:intl/intl.dart';
import 'package:hill_quest/Seller/common/widgets/SellerBottomNavigationBar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/Site Data Screen/widgets/Map_widget.dart';
import 'package:latlong2/latlong.dart';

class LedScreenForm extends StatefulWidget {
  const LedScreenForm({Key? key}) : super(key: key);

  @override
  _LedScreenFormState createState() => _LedScreenFormState();
}

class _LedScreenFormState extends State<LedScreenForm> {
  BaseBloc _addLedBloc = BaseBloc();
  DateTime? _startDate;
  DateTime? _endDate;
  DateTime? startDate;
  AddLedResponseModel? addLedResponseModel;

  // Controllers for text fields
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _widthController = TextEditingController();
  final TextEditingController _lengthController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _longitudeController = TextEditingController();
  final TextEditingController _latitudeController = TextEditingController();
  final TextEditingController startDateController = TextEditingController();
  final TextEditingController endDateController = TextEditingController();
  bool _isLocationFetched = false;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // New fields for state, district, and city
  final BaseBloc _statesBloc = BaseBloc();
  final BaseBloc _districtBloc = BaseBloc();
  final BaseBloc _cityBloc = BaseBloc();
  String? selectedState;
  String? selectedDistrict;
  String? selectedCity;

  @override
  void initState() {
    super.initState();
    _widthController.addListener(_calculateArea);
    _lengthController.addListener(_calculateArea);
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

      // Reverse geocoding to get address from coordinates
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
          print('Address: $address');
          Common.currentAddress = address; // Update Common's address
        });
      }
    } catch (e) {
      print('Error getting location details: $e');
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

  Future<void> _selectDate(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStartDate
          ? (_startDate ?? DateTime.now())
          : (_endDate ?? _startDate ?? DateTime.now()),
      firstDate: isStartDate ? DateTime.now() : (_startDate ?? DateTime.now()),
      lastDate: DateTime(2050),
    );

    if (picked != null) {
      setState(() {
        if (isStartDate) {
          _startDate = picked;
          // Reset end date if it's before the new start date
          if (_endDate != null && _endDate!.isBefore(_startDate!)) {
            _endDate = null;
          }
        } else {
          // Ensure end date is not before start date
          _endDate = picked.isAfter(_startDate!) ? picked : _startDate;
        }
      });
    }
  }

  void _skipToLEDList() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
          builder: (context) =>
              SellerBottomNavigationBar(selectedIndex: 1, initialTab: 'led')),
      (Route<dynamic> route) => false,
    );
  }

  Future<void> _fetchStates() async {
    _statesBloc.add(GetStatesEvent());
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    InputDecoration inputDecoration(
        {required String hintText, String? labelText}) {
      return InputDecoration(
        hintText: hintText,
        labelText: labelText,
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
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: dark ? Colors.grey[900] : Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Theme.of(context).primaryColor),
        title: Text(
          "Add LED Screen",
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        actions: [
          // TextButton(
          //   onPressed: _skipToLEDList,
          //   child: Text('Skip',
          //       style: TextStyle(color: Theme.of(context).primaryColor)),
          // ),
        ],
      ),
      body: BlocProvider(
        create: (context) => _addLedBloc,
        child: BlocConsumer<BaseBloc, BaseState>(
          listener: (context, state) {
            if (state is AddLedSuccessState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    'LED Screen added successfully',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: EdgeInsets.all(10),
                  elevation: 6,
                ),
              );
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LedAddSalientFeatures(
                    ledScreenId: state.addLedResponseModel!.data!.id.toString(),
                    itemType: state.addLedResponseModel!.data!.itemType!,
                  ),
                ),
              );
            } else if (state is BaseErrorState) {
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
                  autovalidateMode: AutovalidateMode.disabled,
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: _titleController,
                        decoration: inputDecoration(
                            hintText: 'Enter Title', labelText: 'Title'),
                        validator: (value) =>
                            value?.isEmpty ?? true ? 'Title is required' : null,
                        style: TextStyle(
                            color: dark ? Colors.white : Colors.black),
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _widthController,
                              decoration: inputDecoration(
                                  hintText: 'Width', labelText: 'Width (ft)'),
                              keyboardType: TextInputType.number,
                              onChanged: (_) => _calculateArea(),
                              validator: (value) => value?.isEmpty ?? true
                                  ? 'Width is required'
                                  : null,
                              style: TextStyle(
                                  color: dark ? Colors.white : Colors.black),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _lengthController,
                              decoration: inputDecoration(
                                  hintText: 'Length', labelText: 'Length (ft)'),
                              keyboardType: TextInputType.number,
                              onChanged: (_) => _calculateArea(),
                              validator: (value) => value?.isEmpty ?? true
                                  ? 'Length is required'
                                  : null,
                              style: TextStyle(
                                  color: dark ? Colors.white : Colors.black),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      TextFormField(
                        controller: _areaController,
                        decoration: inputDecoration(
                            hintText: 'Area (sqft)', labelText: 'Area (sqft)'),
                        keyboardType: TextInputType.number,
                        readOnly: true, // Make it read-only
                        style: TextStyle(
                            color: dark ? Colors.white : Colors.black),
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      TextFormField(
                        onTap: _fillLocationData,
                        controller: _locationController,
                        decoration: inputDecoration(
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
                        style: TextStyle(
                            color: dark ? Colors.white : Colors.black),
                      ),
                      SizedBox(height: RSizes.spaceBtwInputFields),
                      Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: _longitudeController,
                              decoration: inputDecoration(
                                  hintText: 'Longitude',
                                  labelText: 'Longitude'),
                              keyboardType: TextInputType.number,
                              enabled: !_isLocationFetched,
                              style: TextStyle(
                                  color: dark ? Colors.white : Colors.black),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: _latitudeController,
                              decoration: inputDecoration(
                                  hintText: 'Latitude', labelText: 'Latitude'),
                              keyboardType: TextInputType.number,
                              enabled: !_isLocationFetched,
                              style: TextStyle(
                                  color: dark ? Colors.white : Colors.black),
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
                              SizedBox(height: 16),
                              _buildDistrictDropdown(),
                              SizedBox(height: 16),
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
                          backgroundColor: Theme.of(context).primaryColor,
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

  String _formatDateForBackend(DateTime date) {
    return "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";
  }

  Future<void> _showDatePicker(BuildContext context, bool isStartDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        String formattedDate =
            "${picked.year}-${picked.month.toString().padLeft(2, '0')}-${picked.day.toString().padLeft(2, '0')}";
        if (isStartDate) {
          _startDate = DateTime.parse(formattedDate);
        } else {
          _endDate = DateTime.parse(formattedDate);
        }
      });
    }
  }

  Future<void> startDateSelect() async {
    DateTime? pickedDate = await showDatePicker(
      helpText: "Start Date",
      context: context,
      initialDate: startDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2050),
    );

    if (pickedDate != null) {
      if (pickedDate.isAfter(DateTime.now())) {
        String formattedDate =
            "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
        startDateController.text = formattedDate;
        _startDate = DateTime.parse(formattedDate);
        // setValue();
        startDate = pickedDate;
        endDateController.clear();
        if (kDebugMode) {
          print("pickedDate: $formattedDate");
        }
      } else {
        Fluttertoast.showToast(msg: "Please select a date after today");
      }
    }
  }

  Future<void> endDateSelect() async {
    DateTime? pickedDate = await showDatePicker(
      helpText: "End Date",
      context: context,
      initialDate: startDate!,
      firstDate: startDate ?? DateTime.now(),
      lastDate: DateTime(2050),
    );

    if (pickedDate != null) {
      if (pickedDate.isAfter(DateTime.now())) {
        if (startDate!.isAfter(pickedDate) && pickedDate != startDate!) {
          Fluttertoast.showToast(
              msg: "The end date must be after the start date.");
        } else {
          String formattedDate =
              "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
          // String formattedDate = DateFormat('yyyy-MM-dd').format(pickedDate);
          endDateController.text = formattedDate;
          _endDate = DateTime.parse(formattedDate);
          // setValue();
          if (kDebugMode) {
            print("pickedDate: $formattedDate");
          }
        }
      } else {
        Fluttertoast.showToast(msg: "Please select a date after today");
      }
    }
  }

  void _submitForm(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      final addLedRequestModel = AddLedRequestModel(
        title: _titleController.text,
        widthSize: _widthController.text,
        lengthSize: _lengthController.text,
        areaSqft: _areaController.text,
        serviceLocation: _locationController.text,
        longitude: _longitudeController.text,
        latitude: _latitudeController.text,
        stateId: selectedState ?? '1',
        districtId: selectedDistrict ?? '1',
        cityId: selectedCity ?? '1',
      );

      context
          .read<BaseBloc>()
          .add(AddLedEvents(addLedRequestModel: addLedRequestModel));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please fill all required fields')),
      );
    }
  }

  String _formatDateForDisplay(DateTime date) {
    return "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}";
  }
}
