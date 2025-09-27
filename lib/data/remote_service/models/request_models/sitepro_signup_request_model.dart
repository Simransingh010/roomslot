import 'dart:typed_data';

class SiteproSignupRequestModel {
  final String full_name;
  final String email;
  final String phone_number;
  final String gender;
  // final int? state_id;
  // final int? district_id;
  // final String address;
  final String date_of_birth;
  // final int? city_id;
  // final String photo;
  // final String adhar_card;

  SiteproSignupRequestModel({
    required this.full_name,
    required this.email,
    required this.phone_number,
    required this.gender,
    // required this.state_id,
    // required this.district_id,
    // required this.address,
    required this.date_of_birth,
    // required this.city_id,
    // required this.photo,
    // required this.adhar_card,
  });

  @override
  String toString() {
    return 'SiteproSignupRequestModel(full_name: $full_name, email: $email, phone_number: $phone_number, gender: $gender, date_of_birth: $date_of_birth)';
  }
}
