import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/login/login.dart';
import 'package:iconsax/iconsax.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';

import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/data/remote_service/models/request_models/signup_screen_request_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/widgets/terms_modal.dart';
import 'package:shimmer/shimmer.dart'; // Add this import

class SignupForm extends StatefulWidget {
  const SignupForm({
    super.key,
  });

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _agreedToTerms = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    if (value[0] != value[0].toUpperCase()) {
      return 'Name should start with a capital letter';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!EmailValidator.validate(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required';
    }
    if (value.length < 10) {
      return 'Enter a valid phone number';
    }
    return null;
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (value.length < 8) {
      return 'Password must be at least 8 characters long';
    }
    return null;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate() && _agreedToTerms) {
      context.read<BaseBloc>().add(SignupScreenEvents(
            signupScreenRequestModel: SignupScreenRequestModel(
              email: _emailController.text,
              name: _nameController.text,
              password: _passwordController.text,
              phone_number: _phoneController.text,
            ),
          ));
    } else if (!_agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please agree to the terms and conditions.")),
      );
    }
  }

  void _showTermsModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return TermsWebView();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);
    return BlocConsumer<BaseBloc, BaseState>(
      listener: (context, state) {
        if (state is SignupScreenSuccessState) {
          // Navigate to LoginScreen with email and password
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LoginScreen(
                email: _emailController.text,
                password: _passwordController.text,
              ),
            ),
          );
        } else if (state is BaseErrorState) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                // height: ,
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.error_outline, color: Colors.white),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Signup Failed",
                            style: TextStyle(
                                fontSize: 18,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            state.message,
                            style: TextStyle(fontSize: 12, color: Colors.white),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.transparent,
              elevation: 0,
              duration: Duration(seconds: 3),
            ),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: RSizes.spaceBtwSections),
            child: Column(
              children: [
                // Name Field
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.user,
                        color: dark ? Colors.white70 : Colors.black54),
                    labelText: RTexts.fullname,
                    labelStyle: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54),
                    floatingLabelStyle: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54),
                    fillColor: dark ? Colors.grey[800] : Colors.grey[200],
                    filled: true,
                  ),
                  validator: _validateName,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      _nameController.value = TextEditingValue(
                        text: value[0].toUpperCase() + value.substring(1),
                        selection: _nameController.selection,
                      );
                    }
                  },
                ),
                SizedBox(height: RSizes.spaceBtwInputFields),

                // Email Field
                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.direct_right,
                        color: dark ? Colors.white70 : Colors.black54),
                    labelText: RTexts.email,
                    labelStyle: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54),
                    floatingLabelStyle: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54),
                    fillColor: dark ? Colors.grey[800] : Colors.grey[200],
                    filled: true,
                  ),
                  validator: _validateEmail,
                ),
                SizedBox(height: RSizes.spaceBtwInputFields),

                // Phone Field
                TextFormField(
                  controller: _phoneController,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.call,
                        color: dark ? Colors.white70 : Colors.black54),
                    labelText: RTexts.phoneNo,
                    labelStyle: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54),
                    floatingLabelStyle: TextStyle(
                        color: dark
                            ? const Color.fromARGB(179, 255, 233, 233)
                            : Colors.black54),
                    fillColor: dark ? Colors.grey[800] : Colors.grey[200],
                    filled: true,
                  ),
                  validator: _validatePhone,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: RSizes.spaceBtwInputFields),

                // Password Field
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Iconsax.password_check,
                        color: dark ? Colors.white70 : Colors.black54),
                    labelText: RTexts.password,
                    floatingLabelStyle: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54),
                    labelStyle: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54),
                    fillColor: dark ? Colors.grey[800] : Colors.grey[200],
                    filled: true,
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                      icon: Icon(
                        _obscurePassword ? Iconsax.eye_slash : Iconsax.eye,
                        color: dark ? Colors.white70 : Colors.black54,
                      ),
                    ),
                  ),
                  validator: _validatePassword,
                ),
                SizedBox(height: RSizes.spaceBtwInputFields / 2),

                // Terms and Conditions Checkbox
                Row(
                  children: [
                    Transform.scale(
                      scale: 1.2,
                      child: Checkbox(
                        value: _agreedToTerms,
                        onChanged: (value) {
                          setState(() {
                            _agreedToTerms = value ?? false;
                          });
                        },
                        fillColor: MaterialStateProperty.resolveWith(
                          (states) {
                            if (states.contains(MaterialState.selected)) {
                              return Colors.green;
                            }
                            return dark ? Colors.white70 : Colors.grey[400];
                          },
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            "I agree to the ",
                            style: TextStyle(
                              color: dark ? Colors.white70 : Colors.black54,
                              fontSize: 16,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _showTermsModal(context),
                            child: Text(
                              "Terms and Conditions",
                              style: TextStyle(
                                color: dark ? Colors.white : Colors.blue,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: RSizes.spaceBtwInputFields),

                // Sign Up Button
                _buildLoginButton(state, dark),

                // Already have an account? Login
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Already have an account? ",
                      style: TextStyle(
                        color: dark ? Colors.white70 : Colors.black54,
                        fontSize: 16,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: dark ? Colors.white : Colors.blue,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.underline,
                        ),
                      ),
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

  Widget _buildLoginButton(BaseState state, bool dark) {
    return SizedBox(
      width: double.infinity,
      child: state is BaseLoadingState
          ? _buildShimmerButton(dark)
          : ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: dark ? Colors.white : Colors.blue,
                foregroundColor: dark ? Colors.black : Colors.white,
              ),
              child: Text(RTexts.createAccount),
            ),
    );
  }

  Widget _buildShimmerButton(bool dark) {
    return Shimmer.fromColors(
      baseColor: dark ? Colors.grey[700]! : Colors.grey[300]!,
      highlightColor: dark ? Colors.grey[600]! : Colors.grey[100]!,
      child: ElevatedButton(
        onPressed: null,
        style: ElevatedButton.styleFrom(
          backgroundColor: dark ? Colors.white : Colors.blue,
          foregroundColor: dark ? Colors.black : Colors.white,
        ),
        child: Text(RTexts.createAccount),
      ),
    );
  }
}
