import 'package:hill_quest/business_logic/repository/repo/repo.dart';
import 'package:hill_quest/data/abstract_service/remote_service.dart';
import 'package:hill_quest/data/remote_service/hillquest_api_service.dart';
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
import 'package:hill_quest/data/remote_service/models/response_models/add_hoarding_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_led_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_package_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_packge_item_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/add_to_cart_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/checkout_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/city_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/dashboard_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/detail_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/district_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_cart_items_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_pckage_item_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_state_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_states_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/login_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/no_auth_detail_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/onboarding_response_model.dart';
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

import '../../remote_service/models/response_models/add_favourite_response_model.dart';

class RepoImp extends Repo {
  final RemoteDataService _service = HillQuestApiService();

//Get APIs
  @override
  Future<OnboardingResponseModel> onboardingApi() {
    return _service.onboarding();
  }

  @override
  Future<GetCartItemsResponseModel> getCartItemsApi(
      {Map<String, dynamic>? queryParams}) {
    return _service.getCartItemsApi();
  }

  @override
  Future<SiteproGetLedResponseModel> getLedsApi() {
    return _service.getLedsApi();
  }

  Future<GetStateResponseModel> getStateApi() {
    return _service.getStateApi();
  }

// Post APIs
  @override
  Future<GetHomepageResponseModel> getHomepageApi(
      HomepageRequestModel homepageRequestModel) {
    return _service.getHomepageApi(homepageRequestModel);
  }

  @override
  Future<DetailScreenResponseModel> getDetailScreenApi(
      DetailScreenRequestModel detailScreenRequestModel) {
    return _service.getDetailScreenApi(detailScreenRequestModel);
  }

  @override
  Future<SignupScreenResponseModel> signupApi(
      SignupScreenRequestModel signupScreenRequestModel) {
    return _service.signupApi(signupScreenRequestModel);
  }

  @override
  Future<LoginScreenResponseModel> loginApi(
      LoginScreenRequestModel loginScreenRequestModel) {
    return _service.loginApi(loginScreenRequestModel);
  }

  @override
  Future<AddToCartResponseModel> addToCartApi(
      AddToCartRequestModel addToCartRequestModel) {
    return _service.addToCartApi(addToCartRequestModel);
  }

  @override
  Future<SiteproSignupResponseModel> siteproSignupApi(
      SiteproSignupRequestModel requestModel) {
    return _service.siteproSignupApi(requestModel);
  }

  @override
  Future<RemoveCartResponseModel> removeCartApi(
      RemoveCartRequestModel removeCartRequestModel) {
    return _service.removeCartApi(removeCartRequestModel);
  }

  @override
  Future<UpdateUserProfileResponseModel> updateUserProfileApi(
      UpdateUserProfileRequestModel updateUserProfileRequestModel) {
    return _service.updateUserProfileApi(updateUserProfileRequestModel);
  }

  @override
  Future<AddLedResponseModel> addLedApi(AddLedRequestModel addLedRequestModel) {
    return _service.addLedApi(addLedRequestModel);
  }

  @override
  Future<SalientFeatureResponseModel> addSalientFeaturesApi(
      SalientFeatureRequestModel salientFeatureRequestModel) {
    return _service.addSalientFeaturesApi(salientFeatureRequestModel);
  }

  @override
  Future<UploadMediaResponseModel> uploadMediaApi(
      UploadMediaRequestModel uploadMediaRequestModel) {
    return _service.uploadMediaApi(uploadMediaRequestModel);
  }

  @override
  Future<PriceResponseModel> getPriceApi(PriceRequestModel priceRequestModel) {
    return _service.getPriceApi(priceRequestModel);
  }

  @override
  Future<AddHoardingResponseModel> addHoardingApi(
      AddHoardingRequestModel addHoardingRequestModel) {
    return _service.addHoardingApi(addHoardingRequestModel);
  }

  @override
  Future<CityResponseModel> cityApi(CityRequestModel cityRequestModel) {
    return _service.cityApi(cityRequestModel);
  }

  @override
  Future<DistrictResponseModel> districtApi(
      DistrictRequestModel districtRequestModel) {
    return _service.districtApi(districtRequestModel);
  }

  @override
  Future<GetStatesResponseModel> getStatesApi() {
    return _service.getStatesApi();
  }

  @override
  Future<AddPackageResponseModel> addPackageApi(
      AddPackageRequestModel addPackageRequestModel) {
    return _service.addPackageApi(addPackageRequestModel);
  }

  Future<AddPackgeItemResponseModel> addPackageItemApi(
      AddPackageItemRequestModel addPackageItemRequestModel) {
    return _service.addPackageItemApi(addPackageItemRequestModel);
  }

  Future<GetPckageItemResponseModel> getPackageItemApi(
      GetPackageItemRequestModel getPackageItemRequestModel) {
    return _service.getPackageItemApi(getPackageItemRequestModel);
  }

  Future<DashboardResponseModel> getDashboardApi() {
    return _service.getDashboardApi();
  }

  @override
  Future<AddFavouriteResponseModel> addFavouriteApi(
      AddFavouriteRequestModel addFavouriteRequestModel) {
    return _service.addFavouriteApi(addFavouriteRequestModel);
  }

  @override
  Future<UpdateCartResponseModel> updateCartApi(
      UpdateCartRequestModel updateCartRequestModel) {
    return _service.updateCartApi(updateCartRequestModel);
  }

  @override
  Future<CheckoutResponseModel> checkoutApi(
      CheckoutRequestModel checkoutRequestModel) {
    return _service.checkoutApi(checkoutRequestModel);
  }

  @override
  Future<NoAuthDetailResponseModel> noAuthDetailApi(
      NoAuthDetailRequestModel noAuthDetailRequestModel) {
    return _service.noAuthDetailApi(noAuthDetailRequestModel);
  }

  @override
  Future<SubPackageResponseModel> subPackageApi(
      SubPackageRequestModel subPackageRequestModel) {
    return _service.subPackageApi(subPackageRequestModel);
  }
}
