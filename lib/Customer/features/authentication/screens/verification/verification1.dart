import 'package:flutter/material.dart';
import 'package:hill_quest/data/remote_service/models/request_models/sitepro_signup_request_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:get/get.dart';
import 'package:hill_quest/Customer/features/authentication/controllers.verification/verification_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Added import
import 'package:hill_quest/Customer/bloc/base_bloc.dart'; // Added import
import 'package:hill_quest/Seller/screens/subscriptionrequired/subscription_required.dart';

class Verification1 extends StatefulWidget {
  const Verification1({super.key});

  @override
  State<Verification1> createState() => _Verification1State();
}

class _Verification1State extends State<Verification1> {
  final TextEditingController _textFullNameController = TextEditingController();
  final TextEditingController _textPhoneController = TextEditingController();
  final TextEditingController _textEmailController = TextEditingController();
  final controller = Get.find<VerificationController>();
  final _formKey = GlobalKey<FormState>();
  String _selectedGender = 'Select Gender';
  final List<String> _genders = ['Male', 'Female', 'Other'];
  DateTime? _dateOfBirth;
  final BaseBloc _siteproSignUp = BaseBloc(); // Added Bloc instance

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _textFullNameController.text = prefs.getString('user_name') ?? '';
      _textEmailController.text = prefs.getString('user_email') ?? '';
      _textPhoneController.text = prefs.getString('user_phone_number') ?? '';
    });
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    final emailRegExp = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegExp.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    final cleanedNumber = value.replaceAll(RegExp(r'\D'), '');
    if (cleanedNumber.length < 10) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  Widget _buildTextField(
      TextEditingController controller, String label, IconData prefixIcon,
      {String? Function(String?)? validator, bool enabled = true}) {
    final dark = RHelperFunctions.isDarkMode(context);
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(
            color:
                enabled ? (dark ? Colors.white70 : Colors.grey) : Colors.grey),
        floatingLabelStyle: TextStyle(
            color: enabled
                ? (dark ? Colors.white : Theme.of(context).primaryColor)
                : Colors.grey),
        prefixIcon: Icon(prefixIcon,
            size: 20,
            color:
                enabled ? (dark ? Colors.white70 : Colors.grey) : Colors.grey),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: dark ? Colors.grey[800] : Colors.grey[200],
        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
      ),
      style: TextStyle(
          color: enabled ? (dark ? Colors.white : Colors.black) : Colors.grey),
      validator: validator,
      enabled: enabled,
    );
  }

  void _showGenderPicker() {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 250,
        padding: const EdgeInsets.only(top: 6.0),
        margin:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  CupertinoButton(
                    child: const Text('Done'),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
              Expanded(
                child: CupertinoPicker(
                  magnification: 1.22,
                  squeeze: 1.2,
                  useMagnifier: true,
                  itemExtent: 32,
                  scrollController: FixedExtentScrollController(
                    initialItem: _genders.indexOf(_selectedGender),
                  ),
                  onSelectedItemChanged: (int selectedItem) {
                    setState(() {
                      _selectedGender = _genders[selectedItem];
                    });
                  },
                  children: List<Widget>.generate(_genders.length, (int index) {
                    return Center(child: Text(_genders[index]));
                  }),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDatePicker() {
    final DateTime eighteenYearsAgo =
        DateTime.now().subtract(const Duration(days: 365 * 18 + 4));
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 250,
        padding: const EdgeInsets.only(top: 6.0),
        margin:
            EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    child: const Text('Cancel'),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  CupertinoButton(
                    child: const Text('Done'),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
              Expanded(
                child: CupertinoDatePicker(
                  mode: CupertinoDatePickerMode.date,
                  initialDateTime: _dateOfBirth ?? eighteenYearsAgo,
                  maximumDate: eighteenYearsAgo,
                  minimumYear: 1930,
                  maximumYear: eighteenYearsAgo.year,
                  onDateTimeChanged: (DateTime newDateTime) {
                    setState(() {
                      _dateOfBirth = newDateTime;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectDateOfBirth(BuildContext context) {
    _showDatePicker();
  }

  bool _isFormValid() {
    return _formKey.currentState != null &&
        _formKey.currentState!.validate() &&
        _selectedGender != 'Select Gender' &&
        _dateOfBirth != null;
  }

  Future<void> _updateUserRole(String newRole) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_role', newRole);
    print('User role updated to: $newRole');
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return BlocProvider(
      create: (context) => _siteproSignUp,
      child: Scaffold(
        appBar: AppBar(),
        body: BlocConsumer<BaseBloc, BaseState>(
          listener: (context, state) {
            if (state is SiteproSignupSuccessState) {
              // Update user role based on the response
              _updateUserRole(state.siteproSignupResponseModel.user.role ?? 'customer siteprovider');

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text(
                    'Site provider signed up successfully',
                    style: TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.green,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  margin: const EdgeInsets.all(10),
                  elevation: 6,
                ),
              );
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (context) => SubscriptionRequiredScreen()),
              );
            } else if (state is BaseErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.message)),
              );
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              child: SizedBox(
                width: 600,
                height: MediaQuery.of(context).size.height * 0.9,
                child: Padding(
                  padding: const EdgeInsets.all(RSizes.defaultSpace),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      //GREETING
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _textFullNameController.text.isNotEmpty
                                ? "Welcome, ${_textFullNameController.text}!"
                                : "Welcome!",
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          const SizedBox(height: RSizes.spaceBtwSections),
                          Text(RTexts.greetingSubTitle,
                              style: Theme.of(context).textTheme.headlineSmall),
                          const SizedBox(height: RSizes.spaceBtwSections),
                        ],
                      ),
                      Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            const SizedBox(height: RSizes.spaceBtwInputFields),
                            GestureDetector(
                              onTap: _showGenderPicker,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: dark ? Colors.grey[800] : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text('Gender: $_selectedGender',
                                        style:
                                            const TextStyle(color: Colors.black)),
                                    const Icon(Icons.arrow_drop_down,
                                        color: Colors.black),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: RSizes.spaceBtwInputFields),
                            _buildTextField(
                              _textFullNameController,
                              "Full Name",
                              Icons.account_circle_outlined,
                              validator: (value) => value?.isEmpty ?? true
                                  ? 'Full name is required'
                                  : null,
                              enabled: false,
                            ),
                            const SizedBox(height: RSizes.spaceBtwInputFields),
                            _buildTextField(
                              _textEmailController,
                              "Email",
                              Icons.mail_outline_rounded,
                              validator: _validateEmail,
                              enabled: false,
                            ),
                            const SizedBox(height: RSizes.spaceBtwInputFields),
                            _buildTextField(
                              _textPhoneController,
                              "Phone",
                              Icons.phone,
                              validator: _validatePhone,
                              enabled: false,
                            ),
                            const SizedBox(height: RSizes.spaceBtwInputFields),
                            // Date of Birth Picker
                            GestureDetector(
                              onTap: () => _selectDateOfBirth(context),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: dark ? Colors.grey[800] : Colors.grey[200],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _dateOfBirth == null
                                          ? 'Select Date of Birth'
                                          : 'Date of Birth: ${DateFormat('dd/MM/yyyy').format(_dateOfBirth!)}',
                                      style: const TextStyle(color: Colors.black),
                                    ),
                                    const Icon(Icons.calendar_today,
                                        color: Colors.black),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: RSizes.spaceBtwSections),
                            ElevatedButton(
                              onPressed: () {
                                if (_isFormValid()) {
                                  final requestModel = {
                                    'fullName': _textFullNameController.text,
                                    'phone': _textPhoneController.text,
                                    'email': _textEmailController.text,
                                    'gender': _selectedGender.toLowerCase(),
                                    'dob': _dateOfBirth != null
                                        ? DateFormat(
                                                'yyyy-MM-dd') // Corrected format
                                            .format(_dateOfBirth!)
                                        : '',
                                  };

                                  _siteproSignUp.add(
                                    SiteproSignupEvents(
                                      siteproSignupRequestModel:
                                          SiteproSignupRequestModel(
                                        // adhar_card: ,
                                        // city_id: ,
                                        // date_of_birth: ,
                                        // district_id: ,
                                        full_name: _textFullNameController.text,
                                        phone_number: _textPhoneController.text,
                                        // photo: ,
                                        // state_id: ,
                                        email: _textEmailController.text,
                                        gender: _selectedGender.toLowerCase(),
                                        date_of_birth: _dateOfBirth != null
                                            ? DateFormat(
                                                    'yyyy-MM-dd') // Corrected format
                                                .format(_dateOfBirth!)
                                            : '',
                                      ),
                                    ),
                                  ); // Added submit logic
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Please fill all fields',
                                        style: TextStyle(fontSize: 16),
                                      ),
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 3),
                                      behavior: SnackBarBehavior.floating,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  );
                                }
                              },
                              child: const Text('Submit'),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                            ),
                          ],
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
}
