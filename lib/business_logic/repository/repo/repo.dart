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
import 'package:hill_quest/data/remote_service/models/response_models/dashboard_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/detail_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_cart_items_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_pckage_item_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_state_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/login_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/no_auth_detail_response_model.dart';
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
import '../../../data/remote_service/models/response_models/city_response_model.dart';
import '../../../data/remote_service/models/response_models/district_response_model.dart';
import '../../../data/remote_service/models/response_models/get_states_response_model.dart';
import '../../../data/remote_service/models/response_models/onboarding_response_model.dart';

abstract class Repo {
  Future<OnboardingResponseModel> onboardingApi();
  Future<GetStateResponseModel> getStateApi();
  Future<SiteproGetLedResponseModel> getLedsApi();
  Future<DashboardResponseModel> getDashboardApi();

  Future<GetCartItemsResponseModel> getCartItemsApi();
  Future<GetHomepageResponseModel> getHomepageApi(
      HomepageRequestModel homepageRequestModel);
  Future<DetailScreenResponseModel> getDetailScreenApi(
      DetailScreenRequestModel detailScreenRequestModel);
  Future<SignupScreenResponseModel> signupApi(
      SignupScreenRequestModel signupScreenRequestModel);
  Future<LoginScreenResponseModel> loginApi(
      LoginScreenRequestModel loginScreenRequestModel);
  Future<AddToCartResponseModel> addToCartApi(
      AddToCartRequestModel addToCartRequestModel);
  Future<SiteproSignupResponseModel> siteproSignupApi(
      SiteproSignupRequestModel siteproSignupRequestModel);
  Future<RemoveCartResponseModel> removeCartApi(
      RemoveCartRequestModel removeCartRequestModel);
  Future<UpdateUserProfileResponseModel> updateUserProfileApi(
      UpdateUserProfileRequestModel updateUserProfileRequestModel);
  Future<AddLedResponseModel> addLedApi(AddLedRequestModel addLedRequestModel);
  Future<SalientFeatureResponseModel> addSalientFeaturesApi(
      SalientFeatureRequestModel addSalientFeaturesRequestModel);

  Future<UploadMediaResponseModel> uploadMediaApi(
      UploadMediaRequestModel uploadMediaRequestModel);

  Future<PriceResponseModel> getPriceApi(PriceRequestModel priceRequestModel);

  Future<AddHoardingResponseModel> addHoardingApi(
      AddHoardingRequestModel addHoardingRequestModel);

  Future<GetStatesResponseModel> getStatesApi();

  Future<DistrictResponseModel> districtApi(
      DistrictRequestModel districtRequestModel);

  Future<CityResponseModel> cityApi(CityRequestModel cityRequestModel);

  Future<AddPackageResponseModel> addPackageApi(
      AddPackageRequestModel addPackageRequestModel);

  Future<AddPackgeItemResponseModel> addPackageItemApi(
      AddPackageItemRequestModel addPackageItemRequestModel);

  Future<GetPckageItemResponseModel> getPackageItemApi(
      GetPackageItemRequestModel getPackageItemRequestModel);

  Future<AddFavouriteResponseModel> addFavouriteApi(
      AddFavouriteRequestModel addFavouriteRequestModel);

  Future<UpdateCartResponseModel> updateCartApi(
      UpdateCartRequestModel updateCartRequestModel);

  Future<CheckoutResponseModel> checkoutApi(
      CheckoutRequestModel checkoutRequestModel);

  Future<NoAuthDetailResponseModel> noAuthDetailApi(
      NoAuthDetailRequestModel noAuthDetailRequestModel);
  Future<SubPackageResponseModel> subPackageApi(
      SubPackageRequestModel subPackageRequestModel);
}

