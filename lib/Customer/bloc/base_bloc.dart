import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:hill_quest/business_logic/usecase/all_usecase/all_usecases.dart';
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
import 'package:hill_quest/data/remote_service/models/response_models/detail_screen_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/district_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_cart_items_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_homepage_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_pckage_item_response_model.dart';
import 'package:hill_quest/data/remote_service/models/response_models/get_state_response_model.dart';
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
import 'package:hill_quest/data/repository/repo_imp/repo_imp.dart';

import '../../data/remote_service/models/response_models/get_states_response_model.dart';
part 'base_event.dart';
part 'base_state.dart';

class BaseBloc extends Bloc<BaseEvent, BaseState> {
  final UseCase useCase = UseCase(repo: RepoImp());
  BaseBloc() : super(BaseInitial()) {
    on<BaseEvent>((event, emit) {
      print("BaseEvent received: $event");

      emit(BaseLoadingState());
    });

    on<OnBoardingEvents>((event, emit) => _onboardingFunc(event, emit));
    on<HomepageEvents>((event, emit) => _homepageFunc(event, emit));
    on<DetailScreenEvents>((event, emit) => _detailScreenFunc(event, emit));
    on<SignupScreenEvents>((event, emit) => _signupFunc(event, emit));
    on<LoginScreenEvents>((event, emit) => _loginFunc(event, emit));
    on<AddToCartEvents>((event, emit) => _addToCartFunc(event, emit));
    on<GetCartItemEvents>((event, emit) => _getItemCartFunc(event, emit));
    on<SiteproSignupEvents>((event, emit) => _siteProSignupFunc(event, emit));
    on<RemoveCartEvents>((event, emit) => _removeCartFunc(event, emit));
    on<UpdateUserProfileEvents>(
        (event, emit) => _updateUserProfileFunc(event, emit));
    on<AddLedEvents>((event, emit) => _addLedFunc(event, emit));
    on<AddSalientFeaturesEvents>(
        (event, emit) => _addSalientFeatures(event, emit));
    on<UploadMediaEvents>((event, emit) => _uploadMediaFunc(event, emit));
    on<GetPriceEvents>((event, emit) => _setPriceFunc(event, emit));
    on<AddHoardingEvents>((event, emit) => _addHoardingFunc(event, emit));
    on<GetStatesEvent>((event, emit) => _getStates(event, emit));
    on<DistrictEvent>((event, emit) => _districtFunc(event, emit));
    on<CityEvent>((event, emit) => _cityFunc(event, emit));
    on<AddPackageEvents>((event, emit) => _addPackageFunc(event, emit));
    on<AddPackageItemEvents>((event, emit) => _addToPackageFunc(event, emit));
    on<GetPackageItemEvents>((event, emit) => _getPackageItemFunc(event, emit));
    on<GetDashboardEvents>((event, emit) => _getDashboardFunc(event, emit));
    on<AddFavouriteEvents>((event, emit) => _addFavouriteFunc(event, emit));
    on<UpdateCartEvents>((event, emit) => _updateCartFunc(event, emit));
    on<CheckoutEvents>((event, emit) => _checkoutFunc(event, emit));
    on<NoAuthDetailEvents>(
        (event, emit) => _noauthdetailScreenFunc(event, emit));
    on<SubPackageEvents>((event, emit) => _subPackageFunc(event, emit));
  }

  _onboardingFunc(OnBoardingEvents event, Emitter<BaseState> emit) async {
    print(
        "URL : ${Uri.https(Remoteurls.baseUrl, '/api/${Remoteurls.onboarding}')}");

    emit(BaseLoadingState());
    try {
      print("In try block");
      var data = await useCase.onboarding();
      print("Error data : ${data.error}");
      if (data.error == "false") {
        print("If block");
        if (data.onboardingScreenData != null) {
          emit(OnboardingSuccessState(onboardingResponseModel: data));
        } else {
          emit(BaseErrorState("Onboarding data is null"));
        }
      } else {
        emit(BaseErrorState("Onboarding request failed"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Onboarding exception: $e"));
    }
  }

  _getItemCartFunc(GetCartItemEvents event, Emitter<BaseState> emit) async {
    print(
        "URL : ${Uri.https(Remoteurls.baseUrl, '/api/v1/${Remoteurls.getCartItems}')}");

    emit(BaseLoadingState());
    try {
      print("In getItem try block");
      var data = await useCase.getCartItems();
      print("Response data: ${data.toJson()}");

      if (data.status == "success") {
        emit(GetCartItemSuccessState(getCartItemsResponseModel: data));
      } else {
        emit(BaseErrorState(data.message ?? "Failed to retrieve cart items"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("getCartItems exception: $e"));
    }
  }

  _getLEDFunc(GetLedEvents event, Emitter<BaseState> emit) async {
    print(
        "URL : ${Uri.https(Remoteurls.baseUrl, '/api/v1/${Remoteurls.getLeds}')}");

    emit(BaseLoadingState());
    try {
      print("In V try block");
      var data = await useCase.getLeds();
      print("Response data: ${data.toJson()}");

      if (data.title != null && data.title.isNotEmpty) {
        emit(GetLedSuccessState([data])); // Wrap the single response in a list
      } else {
        emit(BaseErrorState(data.title ?? "Failed to retrieve LED items"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState('No Led Screens Found'));
    }
  }

  _homepageFunc(HomepageEvents event, Emitter<BaseState> emit) async {
    print(
        "HomepageEvents received with city: ${event.homepageRequestModel.city}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.getHomepage with request model: ${event.homepageRequestModel}");
      var data = await useCase.getHomepage(event.homepageRequestModel);
      print("Data received from useCase.getHomepage: ${data.status}");
      if (data.status == "success") {
        if (data.homeScreenItem != null) {
          print("Homepage data fetched successfully: ${data.allData}");
          emit(HomepageSuccessState(getHomepageResponseModel: data));
        } else {
          print("Homepage data is null");
          emit(BaseErrorState("Homepage data is null"));
        }
      } else {
        print("Homepage data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Homepage exception: $e"));
    }
  }

  _detailScreenFunc(DetailScreenEvents event, Emitter<BaseState> emit) async {
    print(
        "URL : ${Uri.https(Remoteurls.baseUrl, '/api/v1/${Remoteurls.detailScreen}')}");

    emit(BaseLoadingState());
    try {
      print("In detail screen try block");
      var data = await useCase.getDetailScreen(event.detailScreenRequestModel);
      print("Data received from useCase.getDetailScreen: ${data}");
      if (data.status == "success") {
        print("If block");
        if (data != null) {
          emit(DetailScreenSuccessState(data));
        } else {
          emit(BaseErrorState("Detail Screen data is null"));
        }
      } else {
        print("Detail screen data fetch failed with message: ${data.status}");
        emit(BaseErrorState(
            data.status ?? "Failed to retrieve detail screen data"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Detail Screen exception: $e"));
    }
  }

  _noauthdetailScreenFunc(
      NoAuthDetailEvents event, Emitter<BaseState> emit) async {
    print(
        "URL : ${Uri.https(Remoteurls.baseUrl, '/api/v1/${Remoteurls.noAuthDetail}')}");

    emit(BaseLoadingState());
    try {
      print("In detail screen try block");
      var data = await useCase.noAuthDetail(event.noAuthDetailRequestModel);
      print("Data received from useCase.noAuthDetail: ${data}");
      if (data.status == "success") {
        print("If block");
        if (data != null) {
          emit(NoAuthDetailSuccessState(data));
        } else {
          emit(BaseErrorState("Detail Screen data is null"));
        }
      } else {
        print("Detail screen data fetch failed with message: ${data.status}");
        emit(BaseErrorState(data.status));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Detail Screen exception: $e"));
    }
  }

  _signupFunc(SignupScreenEvents event, Emitter<BaseState> emit) async {
    print(
        "SignupScreenEvents received with model: ${event.signupScreenRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.signup with request model: ${event.signupScreenRequestModel}");
      var data = await useCase.signup(event.signupScreenRequestModel);
      print("Data received from useCase.signup: $data");

      if (data.status == "success") {
        print("Signup data fetched successfully: $data");
        emit(SignupScreenSuccessState(data));
      } else {
        print("Signup Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Signup failed"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Account already Exists."));
    }
  }

  _loginFunc(LoginScreenEvents event, Emitter<BaseState> emit) async {
    print(
        "LoginScreenEvents received with model: ${event.loginScreenRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.login with request model: ${event.loginScreenRequestModel}");
      var data = await useCase.login(event.loginScreenRequestModel);
      print("Data received from useCase.login: ${data}");

      if (data.status == "success") {
        print("login data fetched successfully: $data");
        // if (data.) {
        emit(LoginScreenSuccessState(data));
        // } else {
        // print("Login Screen data is null");
        // emit(BaseErrorState("Login Screen data is null"));
        // }
      } else if (data.status == "error") {
        print("Login Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Invalid credentials"));
      } else {
        print("Login Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Invalid credentials"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("An error occurred. Please try again."));
    }
  }

  _addToCartFunc(AddToCartEvents event, Emitter<BaseState> emit) async {
    print(
        "AddtoCartEvents received with model: ${event.addToCartRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.addtocart with request model: ${event.addToCartRequestModel}");
      var data = await useCase.addToCart(event.addToCartRequestModel);
      print("Data received from useCase.addToCart: ${data}");

      if (data.message == "Item added to cart") {
        print("AddToCart fetched successfully: $data");
        emit(AddToCartSuccessState(data));
      } else {
        print(
            "AddtoCart Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Failed to add item to cart"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("AddToCart exception: $e"));
    }
  }

  //Siteprovider Signup

  _siteProSignupFunc(SiteproSignupEvents event, Emitter<BaseState> emit) async {
    print(
        "SiteproSignupEvents received with model: ${event.siteproSignupRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.signup with request model: ${event.siteproSignupRequestModel}");
      var data = await useCase.siteproSignup(event.siteproSignupRequestModel);
      print("Data received from useCase.signup: $data");

      if (data.status == "success") {
        print("Signup data fetched successfully: $data");
        emit(SiteproSignupSuccessState(data));
      } else if (data.status == "error") {
        print(data.message);
        emit(BaseErrorState(data.message ?? "Unknown error occurred"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Signup Screen exception: $e"));
    }
  }

  _removeCartFunc(RemoveCartEvents event, Emitter<BaseState> emit) async {
    print(
        "RemoveCartEvents received with model: ${event.removeCartRequestModel}");
    emit(BaseLoadingState());
    try {
      print("In remove cart try block");
      var data = await useCase.removeCart(event.removeCartRequestModel);
      print("Data received from useCase.removeCart: ${data}");

      if (data.message == "Item removed from cart") {
        emit(RemoveCartSuccessState(data));
      } else {
        emit(BaseErrorState(data.message ?? "Failed to remove item from cart"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Remove cart exception: $e"));
    }
  }

  _updateUserProfileFunc(
      UpdateUserProfileEvents event, Emitter<BaseState> emit) async {
    print(
        "UpdateUserProfileEvents received with model: ${event.updateUserProfileRequestModel}");
    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.updateUserProfile with request model: ${event.updateUserProfileRequestModel}");
      var data =
          await useCase.updateUserProfile(event.updateUserProfileRequestModel);
      print("Data received from useCase.updateUserProfile: ${data}");
      if (data.status == "success") {
        emit(UpdateUserProfileSuccessState(data));
      } else {
        emit(BaseErrorState(data.message));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Update User Profile exception: $e"));
    }
  }

  _addLedFunc(AddLedEvents event, Emitter<BaseState> emit) async {
    print("AddLedEvents received with model: ${event.addLedRequestModel}");
    emit(BaseLoadingState());
    try {
      var data = await useCase.addLed(event.addLedRequestModel);
      print("Data received from useCase.addLed: $data");

      if (data.message == "LED Screen created successfully") {
        emit(AddLedSuccessState(data));
      } else {
        emit(BaseErrorState(data.message ?? "Unknown error occurred"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Add Led exception: $e"));
    }
  }

  _addHoardingFunc(AddHoardingEvents event, Emitter<BaseState> emit) async {
    print(
        "AddHoardingEvents received with model: ${event.addHoardingRequestModel}");
    emit(BaseLoadingState());
    try {
      var data = await useCase.addHoarding(event.addHoardingRequestModel);
      print("Data received from useCase.addHoarding: $data");

      if (data.message == "Hoarding created successfully") {
        emit(AddHoardingSuccessState(data));
      } else {
        emit(BaseErrorState(data.message ?? "Unknown error occurred"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Add Hoarding exception: $e"));
    }
  }

  _addSalientFeatures(
      AddSalientFeaturesEvents event, Emitter<BaseState> emit) async {
    print(
        "AddSalientFeaturesEvents received with model: ${event.addSalientFeaturesRequestModel}");
    emit(BaseLoadingState());
    try {
      var data = await useCase
          .addSalientFeatures(event.addSalientFeaturesRequestModel);
      print("Data received from useCase.addSalientFeatures: $data");

      if (data.message.toLowerCase().contains("salient feature") &&
          data.message.toLowerCase().contains("successfully")) {
        emit(AddSalientFeaturesSuccessState(data));
      } else {
        emit(BaseErrorState(data.message ?? "Unknown error occurred"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Add Salient Feature exception: $e"));
    }
  }

  _uploadMediaFunc(UploadMediaEvents event, Emitter<BaseState> emit) async {
    print("Upload Media received with model: ${event.uploadMediaRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.uploadMedia with request model: ${event.uploadMediaRequestModel}");
      var data = await useCase.uploadMedia(event.uploadMediaRequestModel);
      print("Data received from useCase.uploadMedia: $data");

      emit(UploadMediaSuccessState(data));
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Upload Media exception: $e"));
    }
  }

  _setPriceFunc(GetPriceEvents event, Emitter<BaseState> emit) async {
    emit(BaseLoadingState());
    try {
      var data = await useCase.getPrice(event.priceRequestModel);
      print("Data received from useCase.getprice: $data");
      if (data.message == "Price setting created successfully") {
        emit(GetPriceSuccessState(data));
      } else {
        emit(BaseErrorState(data.message.toString()));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Get Price exception: $e"));
    }
  }

  _getStates(GetStatesEvent event, Emitter<BaseState> emit) async {
    emit(BaseLoadingState());
    try {
      var data = await useCase.getStates();
      print("Success:${data.success == true}");

      if (data.success == true) {
        emit(GetStatesSuccessState(getStatesResponseModel: data));
      } else {
        emit(BaseErrorState(data.message.toString()));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("States exception: $e"));
    }
  }

  _districtFunc(DistrictEvent event, Emitter<BaseState> emit) async {
    emit(BaseLoadingState());
    try {
      var data = await useCase.district(event.districtRequestModel);
      if (data.success == true) {
        emit(DistrictSuccessState(districtResponseModel: data));
      } else {
        emit(BaseErrorState(data.message.toString()));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      if (e is FormatException) {
        emit(BaseErrorState(
            "Server returned an invalid response. Please try again later."));
      } else {
        emit(BaseErrorState("District exception: $e"));
      }
    }
  }

  _cityFunc(CityEvent event, Emitter<BaseState> emit) async {
    emit(BaseLoadingState());
    try {
      var data = await useCase.city(event.cityRequestModel);
      if (data.success == true) {
        emit(CitySuccessState(cityResponseModel: data));
      } else {
        emit(BaseErrorState(data.message.toString()));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("City exception: $e"));
    }
  }

  _addPackageFunc(AddPackageEvents event, Emitter<BaseState> emit) async {
    print(
        "AddPackageEvents received with model: ${event.addPackageRequestModel}");
    emit(BaseLoadingState());
    try {
      var data = await useCase.addPackage(event.addPackageRequestModel);
      print("Data received from useCase.addPackage: ${data.toJson()}");

      if (data.message == "Package created successfully") {
        print("Package created successfully: ${data.toJson()}");
        emit(AddPackageSuccessState(data));
      } else {
        print("Failed to create package: ${data.message}");
        emit(BaseErrorState(data.message ?? "Unknown error occurred"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Add Package exception: $e"));
    }
  }

  _addToPackageFunc(AddPackageItemEvents event, Emitter<BaseState> emit) async {
    print(
        "AddPackageItemEvents received with model: ${event.addPackageItemRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.addPackageItem with request model: ${event.addPackageItemRequestModel}");
      var data = await useCase.addPackageItem(event.addPackageItemRequestModel);
      print("Data received from useCase.addPackageItem: ${data.toJson()}");

      if (data.message == "Package item added successfully") {
        print(
            "AddPackageItemSuccessState fetched successfully: ${data.toJson()}");
        emit(AddPackageItemSuccessState(data, event.itemKey));
      } else {
        print(
            "AddPackageItemSuccessState Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Failed to add item to package"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Failed to add item to package: $e"));
    }
  }

  _getPackageItemFunc(
      GetPackageItemEvents event, Emitter<BaseState> emit) async {
    print(
        "GetPackageItemEvents received with model: ${event.getPackageItemRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.getPackageItem with request model: ${event.getPackageItemRequestModel}");
      var data = await useCase.getPackageItem(event.getPackageItemRequestModel);
      print(
          "Data received from useCase.getPackageItem: ${data.message == "Package items retrieved successfully"}");

      if (data.message == "Package items retrieved successfully") {
        print("GetPackageItemSuccessState fetched successfully: $data");
        emit(GetPackageItemSuccessState(data));
      } else {
        print(
            "GetPackageItemSuccessState Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Failed to fetch package items"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("GetPackageItem exception: $e"));
    }
  }

  _getDashboardFunc(GetDashboardEvents event, Emitter<BaseState> emit) async {
    print(
        "URL : ${Uri.https(Remoteurls.baseUrl, '/api/v1/${Remoteurls.getDashboard}')}");

    emit(BaseLoadingState());
    try {
      print("In Dashboard try block");
      var data = await useCase.getDashboard();
      print("Response data: ${data.toJson()}");

      if (data.status == "success") {
        emit(GetDashboardSuccessState(
            data)); // Wrap the single response in a list
      } else {
        emit(BaseErrorState(data.status));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState('Dashboard exception'));
    }
  }

  _addFavouriteFunc(AddFavouriteEvents event, Emitter<BaseState> emit) async {
    print(
        "AddFavourite received with model: ${event.addFavouriteRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.addFavourite with request model: ${event.addFavouriteRequestModel}");
      var data = await useCase.addFavourite(event.addFavouriteRequestModel);
      print("Data received from useCase.addFavourite: ${data}");

      if (data.message == "Favourite added successfully") {
        print("AddToFavourite fetched successfully: $data");
        emit(AddFavouriteSuccessState(data));
      } else {
        print(
            "AddtoFavourite Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("AddToFavourite exception: $e"));
    }
  }

  _updateCartFunc(UpdateCartEvents event, Emitter<BaseState> emit) async {
    print("UpdateCart received with model: ${event.updateCartRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.updateCart with request model: ${event.updateCartRequestModel}");
      var data = await useCase.updateCart(event.updateCartRequestModel);
      print("Data received from useCase.updateCart: $data");

      if (data.status == "success") {
        print("UpdateCart fetched successfully: $data");
        emit(UpdateCartSuccessState(data));
      } else {
        print(
            "UpdateCart Screen data fetch failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Failed to update cart"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("UpdateCart exception: $e"));
    }
  }

  _checkoutFunc(CheckoutEvents event, Emitter<BaseState> emit) async {
    print("Checkout received with model: ${event.checkoutRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.checkout with request model: ${event.checkoutRequestModel}");
      var data = await useCase.checkout(event.checkoutRequestModel);
      print("Data received from useCase.checkout: ${data.toJson()}");

      if (data.message == "Order processed successfully") {
        print("Checkout completed successfully: ${data.toJson()}");
        emit(CheckoutSuccessState(data));
      } else if (data.message == "Insufficient balance") {
        print("Insufficient balance: ${data.toJson()}");
        emit(BaseErrorState("Insufficient balance"));
      } else {
        print("Checkout failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Failed to checkout"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Checkout exception: $e"));
    }
  }

  _subPackageFunc(SubPackageEvents event, Emitter<BaseState> emit) async {
    print("SubPackage received with model: ${event.subPackageRequestModel}");

    emit(BaseLoadingState());
    try {
      print(
          "Calling useCase.subPackage with request model: ${event.subPackageRequestModel}");
      var data = await useCase.subPackage(event.subPackageRequestModel);
      print("Data received from useCase.subPackage: ${data.toJson()}");

      if (data.message == "Successfully subscribed to package") {
        print("Subsciption Bought successfully: ${data.toJson()}");
        emit(SubPackageSuccessState(data));
      } else {
        print("Subsciption Bought failed with message: ${data.message}");
        emit(BaseErrorState(data.message ?? "Failed to buy subsciption"));
      }
    } catch (e, stacktrace) {
      print("Exception caught: $e");
      print("Stacktrace: $stacktrace");
      emit(BaseErrorState("Subsciption Bought exception: $e"));
    }
  }
}
