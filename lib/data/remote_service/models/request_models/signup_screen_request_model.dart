class SignupScreenRequestModel {
  final String name;
  final String email;
  final String password;
  final String phone_number;

  SignupScreenRequestModel({
    required this.name,
    required this.email,
    required this.password,
    required this.phone_number,
  });

  @override
  String toString() {
    return 'SignupScreenRequestModel(name: $name, email: $email, password: $password, phone_number: $phone_number)';
  }
}
