part of 'base_bloc.dart';

@immutable
abstract class BaseState {}

class BaseInitial extends BaseState {
  @override
  String toString() => 'BaseInitial';
}

class BaseLoadingState extends BaseState {
  @override
  String toString() => 'BaseLoadinSState';
}

class StateLoadingState extends BaseState {
  @override
  String toString() => 'StateLoadingState';
}

class BaseErrorState extends BaseState {
  final String message;

  BaseErrorState(this.message);

  @override
  String toString() => 'BaseErrorState: $message';
}

class StateErrorState extends BaseState {
  final String message;

  StateErrorState(this.message);

  @override
  String toString() => 'StateErrorState: $message';
}

// Get APIs
class OnboardingSuccessState extends BaseState {
  final OnboardingResponseModel onboardingResponseModel;

  OnboardingSuccessState({required this.onboardingResponseModel});

  @override
  String toString() =>
      'OnboardingSuccessState: ${onboardingResponseModel.toString()}';
}

class GetLedSuccessState extends BaseState {
  final List<SiteproGetLedResponseModel> siteproGetLedResponseModels;

  GetLedSuccessState(this.siteproGetLedResponseModels);
}

class GetStateSuccessState extends BaseState {
  final GetStateResponseModel getStateResponseModel;

  GetStateSuccessState({required this.getStateResponseModel});
}

class GetCartItemSuccessState extends BaseState {
  final GetCartItemsResponseModel getCartItemsResponseModel;

  GetCartItemSuccessState({required this.getCartItemsResponseModel});
}

class HomepageSuccessState extends BaseState {
  final GetHomepageResponseModel getHomepageResponseModel;

  HomepageSuccessState({required this.getHomepageResponseModel});

  @override
  String toString() =>
      'HomepageSuccessState: ${getHomepageResponseModel.toString()}';
}

// POST APIs
class DetailScreenSuccessState extends BaseState {
  final DetailScreenResponseModel detailScreenResponseModel;

  DetailScreenSuccessState(this.detailScreenResponseModel);

  @override
  String toString() =>
      'DetailScreenSuccessState: ${detailScreenResponseModel.toString()}';
}

class SignupScreenSuccessState extends BaseState {
  final SignupScreenResponseModel signupScreenResponseModel;

  SignupScreenSuccessState(this.signupScreenResponseModel);

  @override
  String toString() =>
      'SignupScreenSuccessState: ${signupScreenResponseModel.toString()}';
}

class LoginScreenSuccessState extends BaseState {
  final LoginScreenResponseModel loginScreenResponseModel;

  LoginScreenSuccessState(this.loginScreenResponseModel);

  @override
  String tostring() =>
      'LoginScreenSuccessState: ${loginScreenResponseModel.toString()}';
}

class AddToCartSuccessState extends BaseState {
  final AddToCartResponseModel addToCartResponseModel;

  AddToCartSuccessState(this.addToCartResponseModel);

  @override
  String toString() =>
      'AddToCartSuccessState: ${addToCartResponseModel.toString()}';
}

class SiteproSignupSuccessState extends BaseState {
  final SiteproSignupResponseModel siteproSignupResponseModel;

  SiteproSignupSuccessState(this.siteproSignupResponseModel);
}

class SiteproSignupUserExistsState extends BaseState {
  final SiteproSignupResponseModel siteproSignupResponseModel;

  SiteproSignupUserExistsState(this.siteproSignupResponseModel);
}

class RemoveCartSuccessState extends BaseState {
  final RemoveCartResponseModel removeCartResponseModel;

  RemoveCartSuccessState(this.removeCartResponseModel);
}

class UpdateUserProfileSuccessState extends BaseState {
  final UpdateUserProfileResponseModel updateUserProfileResponseModel;

  UpdateUserProfileSuccessState(this.updateUserProfileResponseModel);
}

class AddLedSuccessState extends BaseState {
  final AddLedResponseModel addLedResponseModel;

  AddLedSuccessState(this.addLedResponseModel);
}

class AddSalientFeaturesSuccessState extends BaseState {
  final SalientFeatureResponseModel salientFeatureResponseModel;

  AddSalientFeaturesSuccessState(this.salientFeatureResponseModel);
}

class UploadMediaSuccessState extends BaseState {
  final UploadMediaResponseModel uploadMediaResponseModel;

  UploadMediaSuccessState(this.uploadMediaResponseModel);
}

class GetPriceSuccessState extends BaseState {
  final PriceResponseModel priceResponseModel;

  GetPriceSuccessState(this.priceResponseModel);
}

class AddHoardingSuccessState extends BaseState {
  final AddHoardingResponseModel addHoardingResponseModel;

  AddHoardingSuccessState(this.addHoardingResponseModel);
}

class GetStatesSuccessState extends BaseState {
  final GetStatesResponseModel getStatesResponseModel;

  GetStatesSuccessState({required this.getStatesResponseModel});
}

class DistrictSuccessState extends BaseState {
  final DistrictResponseModel districtResponseModel;

  DistrictSuccessState({required this.districtResponseModel});
}

class CitySuccessState extends BaseState {
  final CityResponseModel cityResponseModel;

  CitySuccessState({required this.cityResponseModel});
}

class AddPackageSuccessState extends BaseState {
  final AddPackageResponseModel addPackageResponseModel;

  AddPackageSuccessState(this.addPackageResponseModel);
}

class AddPackageItemSuccessState extends BaseState {
  final String itemKey;
  final AddPackgeItemResponseModel addPackgeItemResponseModel;

  AddPackageItemSuccessState(this.addPackgeItemResponseModel, this.itemKey);
}

class GetPackageItemSuccessState extends BaseState {
  final GetPckageItemResponseModel getPckageItemResponseModel;

  GetPackageItemSuccessState(this.getPckageItemResponseModel);
}

class GetDashboardSuccessState extends BaseState {
  final DashboardResponseModel dashboardResponseModel;

  GetDashboardSuccessState(this.dashboardResponseModel);
}

class AddFavouriteSuccessState extends BaseState {
  final AddFavouriteResponseModel addFavouriteResponseModel;

  AddFavouriteSuccessState(this.addFavouriteResponseModel);
}

class UpdateCartSuccessState extends BaseState {
  final UpdateCartResponseModel updateCartResponseModel;

  UpdateCartSuccessState(this.updateCartResponseModel);
}

class CheckoutSuccessState extends BaseState {
  final CheckoutResponseModel checkoutResponseModel;

  CheckoutSuccessState(this.checkoutResponseModel);
}

class NoAuthDetailSuccessState extends BaseState {
  final NoAuthDetailResponseModel noAuthDetailResponseModel;

  NoAuthDetailSuccessState(this.noAuthDetailResponseModel);
}

class SubPackageSuccessState extends BaseState {
  final SubPackageResponseModel subPackageResponseModel;

  SubPackageSuccessState(this.subPackageResponseModel);
}

