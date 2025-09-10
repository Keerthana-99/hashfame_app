class PostviewModel {
  String? idHash;
  UserDetails? userDetails;
  bool isHighValue;
  String? createdAt;
  String? createdAtDate;
  String? description;
  RequestDetails? requestDetails;
  String? status;
  String? serviceType;
  String? targetAudience;
  bool isOpen;
  bool isPanIndia;
  bool anyLanguage;
  bool isDealClosed;
  String? slug;

  PostviewModel({
    this.idHash,
    this.userDetails,
    this.isHighValue = false,
    this.createdAt,
    this.createdAtDate,
    this.description,
    this.requestDetails,
    this.status,
    this.serviceType,
    this.targetAudience,
    this.isOpen = false,
    this.isPanIndia = false,
    this.anyLanguage = false,
    this.isDealClosed = false,
    this.slug,
  });

  factory PostviewModel.fromJson(Map<String, dynamic> json) {
    return PostviewModel(
      idHash: json['id_hash'],
      userDetails: json['user_details'] != null
          ? UserDetails.fromJson(json['user_details'])
          : null,
      isHighValue: json['is_high_value'] ?? false,
      createdAt: json['created_at'],
      createdAtDate: json['created_at_date'],
      description: json['description'],
      requestDetails: json['request_details'] != null
          ? RequestDetails.fromJson(json['request_details'])
          : null,
      status: json['status'],
      serviceType: json['service_type'],
      targetAudience: json['target_audience'],
      isOpen: json['is_open'] ?? false,
      isPanIndia: json['is_pan_india'] ?? false,
      anyLanguage: json['any_language'] ?? false,
      isDealClosed: json['is_deal_closed'] ?? false,
      slug: json['slug'],
    );
  }
}

class UserDetails {
  String? name;
  String? profileImage;
  String? company;
  String? designation;

  UserDetails({
    this.name,
    this.profileImage,
    this.company,
    this.designation,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      name: json['name'],
      profileImage: json['profile_image'],
      company: json['company'],
      designation: json['designation'],
    );
  }
}

class RequestDetails {
  FollowersRange? followersRange;
  List<String>? categories;
  int? creatorCountMin;
  int? creatorCountMax;
  String? budget;
  String? brand;
  List<String>? languages;
  List<String>? platform;

  RequestDetails({
    this.followersRange,
    this.categories,
    this.creatorCountMin,
    this.creatorCountMax,
    this.budget,
    this.brand,
    this.languages,
    this.platform,
  });

  factory RequestDetails.fromJson(Map<String, dynamic> json) {
    return RequestDetails(
      followersRange: json['followers_range'] != null
          ? FollowersRange.fromJson(json['followers_range'])
          : null,
      categories: json['categories'] != null
          ? List<String>.from(json['categories'])
          : [],
      creatorCountMin: json['creator_count_min'],
      creatorCountMax: json['creator_count_max'],
      budget: json['budget'],
      brand: json['brand'],
      languages: json['languages'] != null
          ? List<String>.from(json['languages'])
          : [],
      platform: json['platform'] != null
          ? List<String>.from(json['platform'])
          : [],
    );
  }
}

class FollowersRange {
  String? igFollowersMin;
  String? igFollowersMax;
  String? ytSubscribersMin;
  String? ytSubscribersMax;

  FollowersRange({
    this.igFollowersMin,
    this.igFollowersMax,
    this.ytSubscribersMin,
    this.ytSubscribersMax,
  });

  factory FollowersRange.fromJson(Map<String, dynamic> json) {
    return FollowersRange(
      igFollowersMin: json['ig_followers_min'],
      igFollowersMax: json['ig_followers_max'],
      ytSubscribersMin: json['yt_subscribers_min'],
      ytSubscribersMax: json['yt_subscribers_max'],
    );
  }
}
