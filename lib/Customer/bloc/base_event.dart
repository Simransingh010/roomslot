part of 'base_bloc.dart';

@immutable
abstract class BaseEvent {}

// Get APIs
class OnBoardingEvents extends BaseEvent {}

class GetCartItemEvents extends BaseEvent {}

class GetLedEvents extends BaseEvent {}

class GetDashboardEvents extends BaseEvent {}

//Post APIs
class HomepageEvents extends BaseEvent {
  final HomepageRequestModel homepageRequestModel;

  HomepageEvents({required this.homepageRequestModel});
}

class DetailScreenEvents extends BaseEvent {
  final DetailScreenRequestModel detailScreenRequestModel;

  DetailScreenEvents({required this.detailScreenRequestModel});
}

class SignupScreenEvents extends BaseEvent {
  final SignupScreenRequestModel signupScreenRequestModel;

  SignupScreenEvents({required this.signupScreenRequestModel});
}

class LoginScreenEvents extends BaseEvent {
  final LoginScreenRequestModel loginScreenRequestModel;

  LoginScreenEvents({required this.loginScreenRequestModel});
}

class AddToCartEvents extends BaseEvent {
  final AddToCartRequestModel addToCartRequestModel;

  AddToCartEvents({required this.addToCartRequestModel});
}

class SiteproSignupEvents extends BaseEvent {
  final SiteproSignupRequestModel siteproSignupRequestModel;

  SiteproSignupEvents({required this.siteproSignupRequestModel});
}

class RemoveCartEvents extends BaseEvent {
  final RemoveCartRequestModel removeCartRequestModel;

  RemoveCartEvents({required this.removeCartRequestModel});
}

class UpdateUserProfileEvents extends BaseEvent {
  final UpdateUserProfileRequestModel updateUserProfileRequestModel;

  UpdateUserProfileEvents({required this.updateUserProfileRequestModel});
}

class AddLedEvents extends BaseEvent {
  final AddLedRequestModel addLedRequestModel;

  AddLedEvents({required this.addLedRequestModel});
}

class AddSalientFeaturesEvents extends BaseEvent {
  final SalientFeatureRequestModel addSalientFeaturesRequestModel;

  AddSalientFeaturesEvents({required this.addSalientFeaturesRequestModel});
}

class UploadMediaEvents extends BaseEvent {
  final UploadMediaRequestModel uploadMediaRequestModel;

  UploadMediaEvents({required this.uploadMediaRequestModel});
}

class GetPriceEvents extends BaseEvent {
  final PriceRequestModel priceRequestModel;

  GetPriceEvents({required this.priceRequestModel});
}

class AddHoardingEvents extends BaseEvent {
  final AddHoardingRequestModel addHoardingRequestModel;

  AddHoardingEvents({required this.addHoardingRequestModel});
}

class GetStatesEvent extends BaseEvent {}

class DistrictEvent extends BaseEvent {
  final DistrictRequestModel districtRequestModel;

  DistrictEvent({required this.districtRequestModel});
}

class CityEvent extends BaseEvent {
  final CityRequestModel cityRequestModel;

  CityEvent({required this.cityRequestModel});
}

class AddPackageEvents extends BaseEvent {
  final AddPackageRequestModel addPackageRequestModel;

  AddPackageEvents({required this.addPackageRequestModel});
}

class AddPackageItemEvents extends BaseEvent {
  final AddPackageItemRequestModel addPackageItemRequestModel;
  final String itemKey;

  AddPackageItemEvents({
    required this.addPackageItemRequestModel,
    required this.itemKey,
  });
}

class GetPackageItemEvents extends BaseEvent {
  final GetPackageItemRequestModel getPackageItemRequestModel;

  GetPackageItemEvents({required this.getPackageItemRequestModel});
}


class AddFavouriteEvents extends BaseEvent{
  final AddFavouriteRequestModel addFavouriteRequestModel;

  AddFavouriteEvents({required this.addFavouriteRequestModel});
}
class UpdateCartEvents extends BaseEvent{
  final UpdateCartRequestModel updateCartRequestModel;

  UpdateCartEvents({required this.updateCartRequestModel});
}

class CheckoutEvents extends BaseEvent{
  final CheckoutRequestModel checkoutRequestModel;

  CheckoutEvents({required this.checkoutRequestModel});
} 
  class NoAuthDetailEvents extends BaseEvent{
    final NoAuthDetailRequestModel noAuthDetailRequestModel;
  
    NoAuthDetailEvents({required this.noAuthDetailRequestModel});
  }

  class SubPackageEvents extends BaseEvent{
    final SubPackageRequestModel subPackageRequestModel;
  
    SubPackageEvents({required this.subPackageRequestModel});
  } 



