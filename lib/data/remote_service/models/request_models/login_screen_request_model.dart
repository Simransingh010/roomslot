class LoginScreenRequestModel {
 String email;
 String password;

  LoginScreenRequestModel({
    required this.email,
    required this.password,
  });

  @override
  String toString() {
    return 'LoginScreenRequestModel(email: $email, password: $password)';
  }
}
