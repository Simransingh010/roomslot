/// error : "false"
/// onboarding_screen_data : {"id":1,"title":"Onboarding Screen","description":"This is dummy content","upload_related_doc":["https://himachal365.s3.ap-south-1.amazonaws.com/14/01J35892NSJ9DJZV8BTHNPCT40.jpg"]}

class OnboardingResponseModel {
  OnboardingResponseModel({
    String? error,
    OnboardingScreenData? onboardingScreenData,
  }) {
    _error = error;
    _onboardingScreenData = onboardingScreenData;
  }

  OnboardingResponseModel.fromJson(dynamic json) {
    _error = json['error'];
    _onboardingScreenData = json['onboarding_screen_data'] != null
        ? OnboardingScreenData.fromJson(json['onboarding_screen_data'])
        : null;
  }
  String? _error;
  OnboardingScreenData? _onboardingScreenData;
  OnboardingResponseModel copyWith({
    String? error,
    OnboardingScreenData? onboardingScreenData,
  }) =>
      OnboardingResponseModel(
        error: error ?? _error,
        onboardingScreenData: onboardingScreenData ?? _onboardingScreenData,
      );
  String? get error => _error;
  OnboardingScreenData? get onboardingScreenData => _onboardingScreenData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['error'] = _error;
    if (_onboardingScreenData != null) {
      map['onboarding_screen_data'] = _onboardingScreenData?.toJson();
    }
    return map;
  }
}

/// id : 1
/// title : "Onboarding Screen"
/// description : "This is dummy content"
/// upload_related_doc : ["https://himachal365.s3.ap-south-1.amazonaws.com/14/01J35892NSJ9DJZV8BTHNPCT40.jpg"]

class OnboardingScreenData {
  OnboardingScreenData({
    num? id,
    String? title,
    String? description,
    List<String>? uploadRelatedDoc,
  }) {
    _id = id;
    _title = title;
    _description = description;
    _uploadRelatedDoc = uploadRelatedDoc;
  }

  OnboardingScreenData.fromJson(dynamic json) {
    _id = json['id'];
    _title = json['title'];
    _description = json['description'];
    _uploadRelatedDoc = json['upload_related_doc'] != null
        ? json['upload_related_doc'].cast<String>()
        : [];
  }
  num? _id;
  String? _title;
  String? _description;
  List<String>? _uploadRelatedDoc;
  OnboardingScreenData copyWith({
    num? id,
    String? title,
    String? description,
    List<String>? uploadRelatedDoc,
  }) =>
      OnboardingScreenData(
        id: id ?? _id,
        title: title ?? _title,
        description: description ?? _description,
        uploadRelatedDoc: uploadRelatedDoc ?? _uploadRelatedDoc,
      );
  num? get id => _id;
  String? get title => _title;
  String? get description => _description;
  List<String>? get uploadRelatedDoc => _uploadRelatedDoc;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['title'] = _title;
    map['description'] = _description;
    map['upload_related_doc'] = _uploadRelatedDoc;
    return map;
  }
}
