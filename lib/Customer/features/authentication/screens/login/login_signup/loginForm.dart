import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hill_quest/Customer/bloc/base_bloc.dart';
import 'package:hill_quest/Customer/common/widgets/bottomNavigationBar.dart';
import 'package:hill_quest/Customer/features/authentication/screens/forget_password/forget_password.dart';
import 'package:hill_quest/Customer/features/authentication/screens/onboarding/onboarding.dart';
import 'package:hill_quest/Customer/features/authentication/screens/signup/signup.dart';
import 'package:hill_quest/data/remote_service/models/request_models/login_screen_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/login_screen_response_model.dart';
import 'package:hill_quest/utils/constants/sizes.dart';
import 'package:hill_quest/utils/constants/text_strings.dart';
import 'package:hill_quest/utils/helpers/helper_functions.dart';
import 'package:iconsax/iconsax.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shimmer/shimmer.dart';

class LoginForm extends StatefulWidget {
  final String? email;
  final String? password;

  const LoginForm({super.key, this.email, this.password});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final BaseBloc _loginBloc = BaseBloc();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  bool _obscurePassword = true;
  bool _rememberMe = true;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.email ?? '');
    _passwordController = TextEditingController(text: widget.password ?? '');

    if (widget.email != null && widget.password != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _submitForm());
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_emailController.text.isNotEmpty &&
        _passwordController.text.isNotEmpty) {
      _loginBloc.add(LoginScreenEvents(
        loginScreenRequestModel: LoginScreenRequestModel(
          email: _emailController.text,
          password: _passwordController.text,
        ),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    final dark = RHelperFunctions.isDarkMode(context);

    return BlocConsumer<BaseBloc, BaseState>(
      bloc: _loginBloc,
      listener: (context, state) {
        if (state is LoginScreenSuccessState) {
          _handleLoginSuccess(context, state.loginScreenResponseModel);
        } else if (state is BaseErrorState) {
          _showErrorSnackBar(context);
        }
      },
      builder: (context, state) {
        return Form(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: RSizes.spaceBtwSections),
            child: Column(
              children: [
                _buildTextField(
                  controller: _emailController,
                  icon: Iconsax.direct_right,
                  label: RTexts.email,
                  dark: dark,
                ),
                SizedBox(height: RSizes.spaceBtwInputFields),
                _buildTextField(
                  controller: _passwordController,
                  icon: Iconsax.password_check,
                  label: RTexts.password,
                  dark: dark,
                  isPassword: true,
                ),
                SizedBox(height: RSizes.spaceBtwInputFields / 2),
                _buildRememberMeAndForgotPassword(context, dark),
                SizedBox(height: RSizes.spaceBtwInputFields),
                _buildLoginButton(state, dark),
                SizedBox(height: RSizes.spaceBtwItems),
                _buildCreateAccountButton(context, dark),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required IconData icon,
    required String label,
    required bool dark,
    bool isPassword = false,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword && _obscurePassword,
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: dark ? Colors.white70 : Colors.black54),
        labelText: label,
        labelStyle: TextStyle(color: dark ? Colors.white70 : Colors.black54),
        floatingLabelStyle:
            TextStyle(color: dark ? Colors.white70 : Colors.black54),
        fillColor: dark ? Colors.grey[800] : Colors.grey[200],
        filled: true,
        suffixIcon: isPassword
            ? IconButton(
                onPressed: () =>
                    setState(() => _obscurePassword = !_obscurePassword),
                icon: Icon(
                  _obscurePassword ? Iconsax.eye_slash : Iconsax.eye,
                  color: dark ? Colors.white70 : Colors.black54,
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildRememberMeAndForgotPassword(BuildContext context, bool dark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Checkbox(
              value: _rememberMe,
              onChanged: (value) => setState(() => _rememberMe = value!),
              fillColor: MaterialStateProperty.resolveWith(
                (states) => dark ? Colors.white70 : Colors.black54,
              ),
            ),
            Text(RTexts.rememberMe,
                style:
                    TextStyle(color: dark ? Colors.white70 : Colors.black54)),
          ],
        ),
        TextButton(
          onPressed: () {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (BuildContext context) {
                // Start a timer to close the dialog after 3 seconds
                Future.delayed(Duration(seconds: 3), () {
                  Navigator.of(context).pop();
                });

                return AlertDialog(
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Forgot Password"),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 3.0, end: 0.0),
                        duration: Duration(seconds: 3),
                        builder: (context, value, _) =>
                            CircularProgressIndicator(
                          value: value / 3,
                          strokeWidth: 3,
                          backgroundColor: Colors.grey[300],
                          valueColor:
                              AlwaysStoppedAnimation<Color>(Colors.blue),
                        ),
                      ),
                    ],
                  ),
                  content: Text(
                    "We are currently working on this feature. Stay tuned. Please contact the admin to reset your password.",
                  ),
                );
              },
            );
          },
          child: Text(
            RTexts.forgetPassword,
            style: TextStyle(color: dark ? Colors.white : Colors.blue),
          ),
        ),
      ],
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
              child: Text(RTexts.signIn),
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
        child: Text(RTexts.signIn),
      ),
    );
  }

  Widget _buildCreateAccountButton(BuildContext context, bool dark) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SignupScreen()),
        ),
        style: OutlinedButton.styleFrom(
          side: BorderSide(color: dark ? Colors.white : Colors.blue),
        ),
        child: Text(
          RTexts.createAccount,
          style: TextStyle(color: dark ? Colors.white : Colors.blue),
        ),
      ),
    );
  }

  void _handleLoginSuccess(
      BuildContext context, LoginScreenResponseModel responseModel) {
    _storeLoginData(responseModel);
    _showSuccessSnackBar(context, responseModel.userName);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MyBottomNavigationBar()),
    );
  }

  void _showSuccessSnackBar(BuildContext context, String userName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          height: 60,
          decoration: BoxDecoration(
            color: Colors.green,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Welcome $userName!",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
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

  void _showErrorSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          // height: 60,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  "Login Failed: Invalid Credentials",
                  style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold),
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

  Future<void> _storeLoginData(LoginScreenResponseModel responseModel) async {
    final prefs = await SharedPreferences.getInstance();
    // await prefs.clear();
    await prefs.setString('access_token', responseModel.accessToken);
    await prefs.setString('user_name', responseModel.userName);
    await prefs.setString('user_role', responseModel.userRole);
    await prefs.setString('user_email', responseModel.userEmail);
    await prefs.setString('user_phone_number', responseModel.userPhoneNumber);

    await prefs.setString('message', responseModel.message);
    await prefs.setString('token_type', responseModel.tokenType);
    await prefs.setString('status', responseModel.status);
  }
}
