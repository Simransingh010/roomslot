import 'package:hill_quest/business_logic/repository/repo/repo.dart';
import 'package:hill_quest/business_logic/repository/seller_repo/seller_repo.dart';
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
import 'package:hill_quest/data/remote_service/models/response_models/update_user_profile_response_m.dart';
import 'package:hill_quest/data/remote_service/models/response_models/upload_media_response_model.dart';

import '../../../data/remote_service/models/request_models/sitepro_signup_request_model.dart';
import '../../../data/remote_service/models/response_models/city_response_model.dart';
import '../../../data/remote_service/models/response_models/district_response_model.dart';
import '../../../data/remote_service/models/response_models/get_states_response_model.dart';
import '../../../data/remote_service/models/response_models/onboarding_response_model.dart';
import '../../../data/remote_service/models/response_models/update_cart_response_model.dart';

class UseCase {
  final Repo repo;

  UseCase({required this.repo});

  // Get APIs

  Future<OnboardingResponseModel> onboarding() {
    return repo.onboardingApi();
  }
  Future<GetCartItemsResponseModel> getCartItems() {
    return repo.getCartItemsApi();
  }
  Future<GetStateResponseModel> getState() {
    return repo.getStateApi();
  }
Future<SiteproGetLedResponseModel> getLeds() {
    return repo.getLedsApi();
  }
  Future<DashboardResponseModel> getDashboard() {
    return repo.getDashboardApi();
  }




  // Post APIs
  Future<GetHomepageResponseModel> getHomepage(HomepageRequestModel homepageRequestModel) {
    return repo.getHomepageApi(homepageRequestModel);
  }
  Future<DetailScreenResponseModel> getDetailScreen(DetailScreenRequestModel detailScreenRequestModel) {
    return repo.getDetailScreenApi(detailScreenRequestModel);
  }
  Future<SignupScreenResponseModel> signup(SignupScreenRequestModel signupScreenRequestModel) {
    return repo.signupApi(signupScreenRequestModel);
  }
  Future<LoginScreenResponseModel> login(LoginScreenRequestModel loginScreenRequestModel) {
    return repo.loginApi(loginScreenRequestModel);
  }
  Future<AddToCartResponseModel> addToCart(AddToCartRequestModel addToCartRequestModel) {
    return repo.addToCartApi(addToCartRequestModel);
  }

  Future<SiteproSignupResponseModel> siteproSignup(SiteproSignupRequestModel siteproSignupRequestModel) {
    return repo.siteproSignupApi(siteproSignupRequestModel);
  } 
  Future<RemoveCartResponseModel> removeCart(RemoveCartRequestModel removeCartRequestModel) {
    return repo.removeCartApi(removeCartRequestModel);
  }
  Future<UpdateUserProfileResponseModel> updateUserProfile(UpdateUserProfileRequestModel updateUserProfileRequestModel) {
    return repo.updateUserProfileApi(updateUserProfileRequestModel);
  }
  Future<AddLedResponseModel> addLed(AddLedRequestModel addLedRequestModel) {
    return repo.addLedApi(addLedRequestModel);
  }
  Future<SalientFeatureResponseModel> addSalientFeatures(SalientFeatureRequestModel addSalientFeaturesRequestModel) {
    return repo.addSalientFeaturesApi(addSalientFeaturesRequestModel);
  }

  Future<UploadMediaResponseModel> uploadMedia(UploadMediaRequestModel uploadMediaRequestModel) {
    return repo.uploadMediaApi(uploadMediaRequestModel);
  }
  Future<PriceResponseModel> getPrice(PriceRequestModel priceRequestModel) {
    return repo.getPriceApi(priceRequestModel);
  }
  Future<AddHoardingResponseModel> addHoarding(AddHoardingRequestModel addHoardingRequestModel) {
    return repo.addHoardingApi(addHoardingRequestModel);
  }

  Future<GetStatesResponseModel> getStates(){
    return repo.getStatesApi();
  }

  Future<DistrictResponseModel> district(DistrictRequestModel districtRequestModel){
    return repo.districtApi(districtRequestModel);
  }

  Future<CityResponseModel> city(CityRequestModel cityRequestModel){
    return repo.cityApi(cityRequestModel);
  }

  Future<AddPackageResponseModel> addPackage(AddPackageRequestModel addPackageRequestModel){
    return repo.addPackageApi(addPackageRequestModel);
  }
  Future<AddPackgeItemResponseModel> addPackageItem(AddPackageItemRequestModel addPackageItemRequestModel){
    return repo.addPackageItemApi(addPackageItemRequestModel);
  }

  Future<GetPckageItemResponseModel> getPackageItem(GetPackageItemRequestModel getPackageItemRequestModel){
    return repo.getPackageItemApi(getPackageItemRequestModel);
  }
  Future<AddFavouriteResponseModel> addFavourite(AddFavouriteRequestModel addFavouriteRequestModel){
    return repo.addFavouriteApi(addFavouriteRequestModel);
  }
  Future<UpdateCartResponseModel> updateCart(UpdateCartRequestModel updateCartRequestModel){
    return repo.updateCartApi(updateCartRequestModel);
  }
  Future<CheckoutResponseModel> checkout(CheckoutRequestModel checkoutRequestModel){
    return repo.checkoutApi(checkoutRequestModel);
  }
  Future<NoAuthDetailResponseModel> noAuthDetail(NoAuthDetailRequestModel noAuthDetailRequestModel){
    return repo.noAuthDetailApi(noAuthDetailRequestModel);
  }
  Future<SubPackageResponseModel> subPackage(SubPackageRequestModel subPackageRequestModel){
    return repo.subPackageApi(subPackageRequestModel);
  }
}