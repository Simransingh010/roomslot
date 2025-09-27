import 'dart:convert';

import 'package:hill_quest/data/abstract_service/remote_service.dart';
import 'package:hill_quest/data/constants/remote_urls.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_favourite_response_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_hoarding_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_led_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_package_item.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_package_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/add_to_cart_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/checkout_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/city_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/detail_screen_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/district_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/get_package_item_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/homepage_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/login_screen_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/no_auth_detail_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/price_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/remove_from_cart_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/salient_feature_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/signup_screen_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/sitepro_signup_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/sub_package_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/update_cart_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/update_user_profile_request_model.dart';
import 'package:hill_quest/data/remote_service/models/request_models/upload_media_request_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_favourite_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_hoarding_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_led_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_package_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_packge_item_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_to_cart_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/checkout_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/city_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/dashboard_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/district_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_cart_items_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_pckage_item_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_state_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_states_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/login_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/no_auth_detail_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/onboarding_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/detail_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/price_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/remove_cart_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/salient_feature_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/signup_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/sitepro_get_led_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/sitepro_signup_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/sub_package_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/update_cart_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/update_user_profile_response_m.dart';
import 'package:hill_quest/data/remote_service/models/response_models/upload_media_response_model.dart';
import 'package:hill_quest/data/remote_service/network_utils.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http_parser/http_parser.dart';

class HillQuestApiService extends RemoteDataService {
  @override

  // Get APIs
  Future<OnboardingResponseModel> onboarding() async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.onboarding}");
    print("Url:${url}");
    final json = await NetworkUtils.get(url);
    OnboardingResponseModel model = OnboardingResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<GetStateResponseModel> getStateApi() async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.getState}");
    print("Url:$url");
    final json = await NetworkUtils.get(url);
    GetStateResponseModel model = GetStateResponseModel.fromJson(json);
    return model;
  }

  Future<SiteproGetLedResponseModel> getLedsApi() async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.getLeds}");
    print("Url:$url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");

    final headers = {'Authorization': 'Bearer $token'};
    final json = await NetworkUtils.get(url, headers: headers);
    SiteproGetLedResponseModel model =
        SiteproGetLedResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<GetCartItemsResponseModel> getCartItemsApi() async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.getCartItems}");
    print("Url:$url");
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");
    final headers = {'Authorization': 'Bearer $token'};
    final json = await NetworkUtils.get(url, headers: headers);
    GetCartItemsResponseModel model = GetCartItemsResponseModel.fromJson(json);
    return model;
  }

  // Post APIs
  @override
  Future<GetHomepageResponseModel> getHomepageApi(
      HomepageRequestModel homepageRequestModel) async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.homepage}");
    print("Url:${url}");

    var request = http.MultipartRequest('POST', url);
    request.fields['city'] = homepageRequestModel.city ?? '';

    // request.headers.addAll(
    //   {

    //     'Content-Type': 'application/json',
    //   }
    // );

    var response = await request.send();

    var responseBody = await response.stream.bytesToString();

    var json = await jsonDecode(responseBody);
    print("Json:${json}");

    GetHomepageResponseModel model = GetHomepageResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<DetailScreenResponseModel> getDetailScreenApi(
      DetailScreenRequestModel detailScreenRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.detailScreen}");
    print("Url: $url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    if (token.isEmpty) {
      throw Exception('No access token found. Please log in again.');
    }

    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({
      'item_id': detailScreenRequestModel.item_id.toString(),
      'item_type': detailScreenRequestModel.type.toString(),
    });

    print("Request body: $body");

    try {
      final response = await http.post(url, headers: headers, body: body);
      print("Response status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        DetailScreenResponseModel model =
            DetailScreenResponseModel.fromJson(json);
        return model;
      } else {
        throw Exception(
            'Failed to get detail screen. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print("Exception in getDetailScreenApi: $e");
      rethrow;
    }
  }

  Future<NoAuthDetailResponseModel> noAuthDetailApi(
      NoAuthDetailRequestModel model) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.noAuthDetail}");
    print("URL: $url");

    try {
      final response = await http.post(
        url,
        body: json.encode({
          'item_type': model.item_type,
          'item_id': model.item_id,
        }),
        headers: {
          'Content-Type': 'application/json',
          // Add any other headers that you're using in Postman
        },
      );

      print("Response status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 200) {
        return NoAuthDetailResponseModel.fromJson(json.decode(response.body));
      } else {
        throw Exception(
            'Failed to get detail screen. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print("Exception in noAuthDetailApi: $e");
      throw Exception('Failed to get detail screen: $e');
    }
  }

  //  update User profile
  @override
  Future<UpdateUserProfileResponseModel> updateUserProfileApi(
      UpdateUserProfileRequestModel updateUserProfileRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.updateUserProfile}");
    print("Url:$url");
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");
    final headers = {
      'Authorization': 'Bearer $token',
    };

    final body = jsonEncode({
      'city_id': updateUserProfileRequestModel.cityId,
      'address': updateUserProfileRequestModel.address,
      'district_id': updateUserProfileRequestModel.districtId,
      'state_id': updateUserProfileRequestModel.stateId,
    });

    final response = await http.post(url, headers: headers, body: body);
    final json = jsonDecode(response.body);
    print("API Response: $json");
    UpdateUserProfileResponseModel model =
        UpdateUserProfileResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<SignupScreenResponseModel> signupApi(
      SignupScreenRequestModel signupScreenRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.signupScreen}");
    print("Url:${url}");

    var request = http.MultipartRequest('POST', url);
    request.fields['name'] = signupScreenRequestModel.name;
    request.fields['email'] = signupScreenRequestModel.email;
    request.fields['password'] = signupScreenRequestModel.password;
    request.fields['phone_number'] =
        signupScreenRequestModel.phone_number.toString();
    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    print("Json:$json");
    SignupScreenResponseModel model = SignupScreenResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<LoginScreenResponseModel> loginApi(
      LoginScreenRequestModel loginScreenRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.loginScreen}");
    print("Url:${url}");

    var request = http.MultipartRequest('POST', url);

    request.fields['email'] = loginScreenRequestModel.email;
    request.fields['password'] = loginScreenRequestModel.password;

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    print("Json:$json");
    LoginScreenResponseModel model = LoginScreenResponseModel.fromJson(json);
    return model;
  }

  Future<AddToCartResponseModel> addToCartApi(
      AddToCartRequestModel addToCartRequestModel) async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.addToCart}");
    print("Url:${url}");

    var request = http.MultipartRequest('POST', url);
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['price'] = addToCartRequestModel.price.toString();
    request.fields['discount_price'] =
        // addToCartRequestModel.discount_price.toString();
        request.fields['item_id'] = addToCartRequestModel.item_id.toString();
    request.fields['item_type'] = addToCartRequestModel.type;
    request.fields['quantity'] = addToCartRequestModel.quantity.toString();

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    print("Json:$json");

    AddToCartResponseModel model = AddToCartResponseModel.fromJson(json);
    return model;
  }

  Future<RemoveCartResponseModel> removeCartApi(
      RemoveCartRequestModel removeCartRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.removeCart}");
    print("Url:${url}");

    var request = http.MultipartRequest('POST', url);
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['cart_item_id'] =
        removeCartRequestModel.cart_item_id.toString();

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    print("Json:$json");

    RemoveCartResponseModel model = RemoveCartResponseModel.fromJson(json);
    return model;
  }

  // @override
  // Future<RemoveCartResponseModel> removeCartApi(
  //     RemoveCartRequestModel removeCartRequestModel) async {
  //   final url =
  //       Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.removeCart}");
  //   print("Url:$url");
  //   SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  //   String token = sharedPreferences.getString('access_token') ?? '';
  //   print("Token:$token");
  //   request.fields['item_id'] = removeCartRequestModel.cart_item_id.toString();
  //   final headers = {'Authorization': 'Bearer $token'};
  //   final json = await NetworkUtils.post(url, headers: headers);
  //   RemoveCartResponseModel model = RemoveCartResponseModel.fromJson(json);

  //   return model;
  // }

  //Siteprovider Signup

  @override
  Future<SiteproSignupResponseModel> siteproSignupApi(
      SiteproSignupRequestModel siteproSignupRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.siteproSignup}");

    print("Url: $url");
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    var request = http.MultipartRequest('POST', url);
    request.headers['Authorization'] = 'Bearer $token';
    request.headers['Accept'] = 'application/json';

    // Add text fields
    request.fields['full_name'] = siteproSignupRequestModel.full_name;
    request.fields['email'] = siteproSignupRequestModel.email;
    request.fields['phone_number'] = siteproSignupRequestModel.phone_number;
    request.fields['gender'] = siteproSignupRequestModel.gender;
    request.fields['date_of_birth'] = siteproSignupRequestModel.date_of_birth;
    print("Request fields: ${request.fields}");
    print(
        "Request files: ${request.files.map((f) => '${f.field}: ${f.filename}').toList()}");

    try {
      var streamedResponse = await request.send();
      var response = await http.Response.fromStream(streamedResponse);
      print("Status Code: ${response.statusCode}");
      print("Response Headers: ${response.headers}");
      print("Response Body: ${response.body}");

      final json = jsonDecode(response.body);

      if (json['status'] == 'success') {
        return SiteproSignupResponseModel.fromJson(json);
      } else {
        throw Exception('Failed to create profile: ${json['message']}');
      }
    } catch (e) {
      print("Error: $e");
      throw Exception('Failed to create profile: $e');
    }
  }

  Future<AddLedResponseModel> addLedApi(
      AddLedRequestModel addLedRequestModel) async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.addLed}");
    print("Url:${url}");
    var request = http.MultipartRequest('POST', url);
    // final headers = {'Content-Type': 'application/json'};

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");

    request.headers.addAll({'Authorization': 'Bearer $token'});
    // request.headers.addAll(headers);
    request.fields['title'] = addLedRequestModel.title;
    request.fields['width_size'] = addLedRequestModel.widthSize.toString();
    request.fields['length_size'] = addLedRequestModel.lengthSize.toString();
    request.fields['area_sqft'] = addLedRequestModel.areaSqft.toString();
    request.fields['service_location'] = addLedRequestModel.serviceLocation;
    request.fields['longitude'] = addLedRequestModel.longitude.toString();
    request.fields['latitude'] = addLedRequestModel.latitude.toString();
    // request.fields['available_from'] =
    //     addLedRequestModel.availableFrom.toString();
    // request.fields['available_to'] = addLedRequestModel.availableTo.toString();
    request.fields['state_id'] = addLedRequestModel.stateId;
    request.fields['district_id'] = addLedRequestModel.districtId;
    request.fields['city_id'] = addLedRequestModel.cityId;
    print("Request: ${request.fields}");

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    print("Response: ${response.statusCode}");
    print("Json:$json");
    AddLedResponseModel model = AddLedResponseModel.fromJson(json);
    return model;
  }

  //Add Hoarding

  @override
  Future<AddHoardingResponseModel> addHoardingApi(
      AddHoardingRequestModel addHoardingRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.addHoarding}");
    print("Add Hoarding API URL: $url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({'Authorization': 'Bearer $token'});

    // Add all fields from the request model
    request.fields['title'] = addHoardingRequestModel.title;
    request.fields['type'] = addHoardingRequestModel.type;
    request.fields['width_size'] = addHoardingRequestModel.width_size;
    request.fields['length_size'] = addHoardingRequestModel.length_size;
    request.fields['area_sqft'] = addHoardingRequestModel.area_sqft;
    request.fields['service_location'] =
        addHoardingRequestModel.service_location;
    request.fields['longitude'] = addHoardingRequestModel.longitude;
    request.fields['latitude'] = addHoardingRequestModel.latitude;
    request.fields['state_id'] = addHoardingRequestModel.state_id;
    request.fields['district_id'] = addHoardingRequestModel.district_id;
    request.fields['city_id'] = addHoardingRequestModel.city_id;

    try {
      var response = await request.send();
      var responseBody = await response.stream.bytesToString();
      print("Add Hoarding API Response Status Code: ${response.statusCode}");
      print("Add Hoarding API Response Body: $responseBody");

      if (response.statusCode == 200 || response.statusCode == 201) {
        var json = jsonDecode(responseBody);
        AddHoardingResponseModel model =
            AddHoardingResponseModel.fromJson(json);
        return model;
      } else {
        throw Exception(
            'Failed to add hoarding. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print("Add Hoarding API Exception: $e");
      rethrow;
    }
  }

  Future<SalientFeatureResponseModel> addSalientFeaturesApi(
      SalientFeatureRequestModel salientFeatureRequestModel) async {
    final url = Uri.https(
        Remoteurls.baseUrl, "api/v1/${Remoteurls.addSalientFeatures}");
    print("Url: $url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    final headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({
      'feature_text': salientFeatureRequestModel.feature_text,
      'item_type': salientFeatureRequestModel.item_type,
      'item_id': salientFeatureRequestModel.item_id,
    });

    print("Request body: $body");

    try {
      final response = await http.post(url, headers: headers, body: body);
      print("Response status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 201) {
        var json = jsonDecode(response.body);
        print("Decoded JSON: $json");
        SalientFeatureResponseModel model =
            SalientFeatureResponseModel.fromJson(json);
        return model;
      } else {
        throw Exception(
            'Failed to add salient feature: ${response.statusCode}\nResponse: ${response.body}');
      }
    } catch (e) {
      print("Exception in addSalientFeaturesApi: $e");
      rethrow;
    }
  }

  @override
  Future<UploadMediaResponseModel> uploadMediaApi(
      UploadMediaRequestModel uploadMediaRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.uploadMedia}");

    print("Url: $url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll(
        {'Authorization': 'Bearer $token', 'Accept': 'application/json'});
    request.fields['item_id'] = uploadMediaRequestModel.itemId;
    request.fields['item_type'] = uploadMediaRequestModel.itemType;

    // Decode the JSON string back into a List
    List<dynamic> relatedImages =
        jsonDecode(uploadMediaRequestModel.relatedImages);

    for (var imagePath in relatedImages) {
      if (imagePath is String) {
        var file =
            await http.MultipartFile.fromPath('relatedimages', imagePath);
        request.files.add(file);
      }
    }

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();

    print('Status Code: ${response.statusCode}');
    print('Response Body: $responseBody');

    if (response.statusCode == 201) {
      return UploadMediaResponseModel.fromJson(json.decode(responseBody));
    } else {
      throw Exception(
          'Failed to upload media: ${json.decode(responseBody)['message']}');
    }
  }

  @override
  Future<PriceResponseModel> getPriceApi(
      PriceRequestModel priceRequestModel) async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.getPrice}");
    print("GetPriceApi Url: $url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("GetPriceApi Token: $token");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({
      'Authorization': 'Bearer $token',
      // 'Accept': 'application/json',
    });

    request.fields['item_type'] = priceRequestModel.itemType?.toString() ?? "";
    request.fields['item_id'] = priceRequestModel.itemId.toString();
    request.fields['no_month'] = priceRequestModel.noMonth.toString();
    request.fields['price'] = priceRequestModel.price?.toString() ?? "";

    request.fields['keep_premium'] = priceRequestModel.keepPremium.toString();
    request.fields['sell_package_only'] =
        priceRequestModel.sellPackageOnly.toString();

    print("GetPriceApi Request fields: ${request.fields}");

    try {
      // var streamedResponse = await request.send();
      // var response = await streamedResponse.stream.bytesToString();
      // print("GetPriceApi Response status code: ${response.statusCode}");
      // print("GetPriceApi Response body: ${response.body}");
      var response = await request.send();

      // Get response body
      var responseBody = await response.stream.bytesToString();

      // Decode JSON response
      var jsonResponse = jsonDecode(responseBody);

      print(jsonResponse);
      // Parse JSON response into ProfileResponseModel
      PriceResponseModel model = PriceResponseModel.fromJson(jsonResponse);

      return model;

      // if (response.statusCode == 201) {
      //   return PriceResponseModel.fromJson(json.decode(response));
      // } else {
      //   throw Exception('Failed to set price:');
      // }
    } catch (e) {
      print("GetPriceApi Exception: $e");
      rethrow;
    }
  }

  @override
  Future<CityResponseModel> cityApi(CityRequestModel cityRequestModel) async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.city}");
    print("URL: $url");
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['district_id'] = cityRequestModel.districtId ?? "";
    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    CityResponseModel model = CityResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<DistrictResponseModel> districtApi(
      DistrictRequestModel districtRequestModel) async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.district}");
    print("District API URL: $url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['state_id'] = districtRequestModel.stateId ?? "";

    try {
      var response = await request.send();
      var responseBody = await response.stream.bytesToString();
      print("District API Response Status Code: ${response.statusCode}");
      print("District API Response Body: $responseBody");

      if (response.statusCode == 200) {
        var json = jsonDecode(responseBody);
        DistrictResponseModel model = DistrictResponseModel.fromJson(json);
        return model;
      } else {
        throw Exception(
            'Failed to load districts. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print("District API Exception: $e");
      rethrow;
    }
  }

  @override
  Future<GetStatesResponseModel> getStatesApi() async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.getState}");
    print("Url:${url}");
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");
    final json = await NetworkUtils.get(url,
        headers: {'Authorization': 'Bearer $token'});
    GetStatesResponseModel model = GetStatesResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<AddPackageResponseModel> addPackageApi(
      AddPackageRequestModel addPackageRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.addPackage}");
    print("Url: $url");
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['name'] = addPackageRequestModel.name;
    request.fields['inactive'] = addPackageRequestModel.inactive;
    request.fields['keep_premium'] = addPackageRequestModel.keep_premium;
    request.fields['approved'] = addPackageRequestModel.approved;
    request.fields['state_id'] = addPackageRequestModel.state_id;
    request.fields['district_id'] = addPackageRequestModel.district_id;
    request.fields['city_id'] = addPackageRequestModel.city_id;
    request.fields['is_recommended'] = addPackageRequestModel.is_recommended;
    request.fields['status'] = addPackageRequestModel.status;

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    AddPackageResponseModel model = AddPackageResponseModel.fromJson(json);
    return model;
  }

  Future<AddPackgeItemResponseModel> addPackageItemApi(
      AddPackageItemRequestModel addPackageItemRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.addPackageItem}");
    print("Url: $url");
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['package_id'] = addPackageItemRequestModel.package_id;
    request.fields['item_id'] = addPackageItemRequestModel.item_id;
    request.fields['item_type'] = addPackageItemRequestModel.item_type;

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    AddPackgeItemResponseModel model =
        AddPackgeItemResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<GetPckageItemResponseModel> getPackageItemApi(
      GetPackageItemRequestModel getPackageItemRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.getPackageItem}");
    print("GetPackageItemApi Url: $url");

    try {
      SharedPreferences sharedPreferences =
          await SharedPreferences.getInstance();
      String token = sharedPreferences.getString('access_token') ?? '';
      print("GetPackageItemApi Token: $token");

      if (token.isEmpty) {
        throw Exception('No access token found. Please log in again.');
      }

      final headers = {'Authorization': 'Bearer $token'};
      final body = {'package_id': getPackageItemRequestModel.package_id};
      final response = await http.post(url, headers: headers, body: body);

      print("GetPackageItemApi Response Status Code: ${response.statusCode}");
      print("GetPackageItemApi Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonMap = jsonDecode(response.body);
        print("Comparison: ${jsonMap['data'] is List}");
        if (jsonMap['data'] is List) {
          print("HII");
          return GetPckageItemResponseModel.fromJson(jsonMap);
        } else {
          throw Exception('Unexpected data format in response');
        }
      } else {
        throw Exception(
            'Failed to load package items. Status code: ${response.statusCode}');
      }
    } catch (e) {
      print("GetPackageItemApi Exception: $e");
      rethrow;
    }
  }

  Future<DashboardResponseModel> getDashboardApi() async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.getDashboard}");
    print("Url:$url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");

    final headers = {'Authorization': 'Bearer $token'};
    final json = await NetworkUtils.get(url, headers: headers);
    DashboardResponseModel model = DashboardResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<AddFavouriteResponseModel> addFavouriteApi(
      AddFavouriteRequestModel addFavouriteRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.addFavourite}");
    print("Url: $url");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token: $token");

    final headers = {
      'Authorization': 'Bearer $token',
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({
      'item_type': addFavouriteRequestModel.itemType,
      'item_id': addFavouriteRequestModel.itemId,
    });

    print("Request body: $body");

    try {
      final response = await http.post(url, headers: headers, body: body);
      print("Response status code: ${response.statusCode}");
      print("Response body: ${response.body}");

      if (response.statusCode == 201) {
        var json = jsonDecode(response.body);
        print("Decoded JSON: $json");
        AddFavouriteResponseModel model =
            AddFavouriteResponseModel.fromJson(json);
        return model;
      } else {
        throw Exception(
            'Failed to add favourite: ${response.statusCode}\nResponse: ${response.body}');
      }
    } catch (e) {
      print("Exception in addFavouriteApi: $e");
      rethrow;
    }
  }

  @override
  Future<SubPackageResponseModel> subPackageApi(
      SubPackageRequestModel subPackageRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.subPackage}");
    print("Url:${url}");

    var request = http.MultipartRequest('POST', url);
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['package_id'] = subPackageRequestModel.packageName;
    request.fields['amount'] = subPackageRequestModel.amount.toString();
    request.fields['validation_in_month'] =
        subPackageRequestModel.validationInMonth.toString();
    request.fields['role'] = subPackageRequestModel.role;
    request.fields['no_ledscreen'] =
        subPackageRequestModel.noLedscreen.toString();
    request.fields['no_hoarding'] =
        subPackageRequestModel.noHoarding.toString();
    request.fields['no_package'] = subPackageRequestModel.noPackage.toString();
    request.fields['no_premium_spot'] =
        subPackageRequestModel.noPremiumSpot.toString();

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    print("Json:$json");

    SubPackageResponseModel model = SubPackageResponseModel.fromJson(json);
    return model;
  }

  @override
  Future<UpdateCartResponseModel> updateCartApi(
      UpdateCartRequestModel updateCartRequestModel) async {
    final url =
        Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.updateCart}");
    print("Url:${url}");

    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");

    final headers = {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    };

    final body = jsonEncode({
      'cart_item_id': updateCartRequestModel.cartItemId,
      'action': updateCartRequestModel.action,
    });

    try {
      final response = await http.post(url, headers: headers, body: body);
      print("Response status: ${response.statusCode}");
      print("Response body: ${response.body}");

      final json = jsonDecode(response.body);
      UpdateCartResponseModel model = UpdateCartResponseModel.fromJson(json);
      return model;
    } catch (e) {
      print("Error in updateCartApi: $e");
      rethrow;
    }
  }

  @override
  Future<CheckoutResponseModel> checkoutApi(
      CheckoutRequestModel checkoutRequestModel) async {
    final url = Uri.https(Remoteurls.baseUrl, "api/v1/${Remoteurls.checkout}");
    print("Url:${url}");

    var request = http.MultipartRequest('POST', url);
    SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
    String token = sharedPreferences.getString('access_token') ?? '';
    print("Token:$token");
    request.headers.addAll({'Authorization': 'Bearer $token'});
    request.fields['payment_method'] =
        checkoutRequestModel.payment_method.toString();
    request.fields['cart_id'] = checkoutRequestModel.cart_id.toString();

    var response = await request.send();
    var responseBody = await response.stream.bytesToString();
    var json = await jsonDecode(responseBody);
    print("Json:$json");

    CheckoutResponseModel model = CheckoutResponseModel.fromJson(json);
    return model;
  }
}
