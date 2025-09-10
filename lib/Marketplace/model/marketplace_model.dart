class MarketplaceModel {
  final String idHash;
  final UserDetails userDetails;
  final bool isHighValue;
  final String createdAt;
  final String createdAtDate;
  final String description;
  final RequestDetails? requestDetails;  // Nullable
  final String status;
  final String serviceType;
  final String targetAudience;
  final bool isOpen;
  final bool isPanIndia;
  final bool anyLanguage;
  final bool isDealClosed;
  final String slug;

  MarketplaceModel({
    required this.idHash,
    required this.userDetails,
    required this.isHighValue,
    required this.createdAt,
    required this.createdAtDate,
    required this.description,
    this.requestDetails,
    required this.status,
    required this.serviceType,
    required this.targetAudience,
    required this.isOpen,
    required this.isPanIndia,
    required this.anyLanguage,
    required this.isDealClosed,
    required this.slug,
  });

  factory MarketplaceModel.fromJson(Map<String, dynamic> json) {
    return MarketplaceModel(
      idHash: json['id_hash'] ?? '',
      userDetails: json['user_details'] != null
          ? UserDetails.fromJson(json['user_details'])
          : UserDetails(name: '', profileImage: '', company: null, designation: null),
      isHighValue: json['is_high_value'] ?? false,
      createdAt: json['created_at'] ?? '',
      createdAtDate: json['created_at_date'] ?? '',
      description: json['description'] ?? '',
      requestDetails: json['request_details'] != null
          ? RequestDetails.fromJson(json['request_details'])
          : null,
      status: json['status'] ?? '',
      serviceType: json['service_type'] ?? '',
      targetAudience: json['target_audience'] ?? '',
      isOpen: json['is_open'] ?? false,
      isPanIndia: json['is_pan_india'] ?? false,
      anyLanguage: json['any_language'] ?? false,
      isDealClosed: json['is_deal_closed'] ?? false,
      slug: json['slug'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id_hash': idHash,
      'user_details': userDetails.toJson(),
      'is_high_value': isHighValue,
      'created_at': createdAt,
      'created_at_date': createdAtDate,
      'description': description,
      'request_details': requestDetails?.toJson(),
      'status': status,
      'service_type': serviceType,
      'target_audience': targetAudience,
      'is_open': isOpen,
      'is_pan_india': isPanIndia,
      'any_language': anyLanguage,
      'is_deal_closed': isDealClosed,
      'slug': slug,
    };
  }
}

class UserDetails {
  final String name;
  final String profileImage;
  final String? company;
  final String? designation;

  UserDetails({
    required this.name,
    required this.profileImage,
    this.company,
    this.designation,
  });

  factory UserDetails.fromJson(Map<String, dynamic> json) {
    return UserDetails(
      name: json['name'] ?? '',
      profileImage: json['profile_image'] ?? '',
      company: json['company'],
      designation: json['designation'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'profile_image': profileImage,
      'company': company,
      'designation': designation,
    };
  }
}

class RequestDetails {
  final FollowersRange followersRange;
  final List<String> categories;
  final int creatorCountMin;
  final int creatorCountMax;
  final String budget;
  final String brand;
  final List<String> languages;
  final List<String> platform;

  RequestDetails({
    required this.followersRange,
    required this.categories,
    required this.creatorCountMin,
    required this.creatorCountMax,
    required this.budget,
    required this.brand,
    required this.languages,
    required this.platform,
  });

  factory RequestDetails.fromJson(Map<String, dynamic> json) {
    return RequestDetails(
      followersRange: json['followers_range'] != null
          ? FollowersRange.fromJson(json['followers_range'])
          : FollowersRange(igFollowersMin: '', igFollowersMax: '', ytSubscribersMin: '', ytSubscribersMax: ''),
      categories: json['categories'] != null
          ? List<String>.from(json['categories'])
          : [],
      creatorCountMin: json['creator_count_min'] ?? 0,
      creatorCountMax: json['creator_count_max'] ?? 0,
      budget: json['budget'] ?? '',
      brand: json['brand'] ?? '',
      languages: json['languages'] != null
          ? List<String>.from(json['languages'])
          : [],
      platform: json['platform'] != null
          ? List<String>.from(json['platform'])
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'followers_range': followersRange.toJson(),
      'categories': categories,
      'creator_count_min': creatorCountMin,
      'creator_count_max': creatorCountMax,
      'budget': budget,
      'brand': brand,
      'languages': languages,
      'platform': platform,
    };
  }
}

class FollowersRange {
  final String igFollowersMin;
  final String igFollowersMax;
  final String ytSubscribersMin;
  final String ytSubscribersMax;

  FollowersRange({
    required this.igFollowersMin,
    required this.igFollowersMax,
    required this.ytSubscribersMin,
    required this.ytSubscribersMax,
  });

  factory FollowersRange.fromJson(Map<String, dynamic> json) {
    return FollowersRange(
      igFollowersMin: json['ig_followers_min'] ?? '',
      igFollowersMax: json['ig_followers_max'] ?? '',
      ytSubscribersMin: json['yt_subscribers_min'] ?? '',
      ytSubscribersMax: json['yt_subscribers_max'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'ig_followers_min': igFollowersMin,
      'ig_followers_max': igFollowersMax,
      'yt_subscribers_min': ytSubscribersMin,
      'yt_subscribers_max': ytSubscribersMax,
    };
  }
}
