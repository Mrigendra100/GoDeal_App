class UserModel {
  final String id;
  final String email;
  final String name;
  final String phone;
  final String role; // "buyer", "seller", or "both"
  final String? avatarUrl;
  final SubscriptionInfo? sellerSubscription;
  final SubscriptionInfo? buyerSubscription;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    required this.phone,
    required this.role,
    this.avatarUrl,
    this.sellerSubscription,
    this.buyerSubscription,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Safely access subscriptions
    // final subscriptions = json['subscriptions'];
    // final sellerSub = subscriptions is Map<String, dynamic>
    //     ? subscriptions['seller']
    //     : null;
    // final buyerSub = subscriptions is Map<String, dynamic>
    //     ? subscriptions['buyer']
    //     : null;

    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      role: json['role'] as String,
      avatarUrl: json['avatar_url'] as String?,
      // sellerSubscription: sellerSub is Map<String, dynamic>
      //     ? SubscriptionInfo.fromJson(sellerSub)
      //     : null,
      // buyerSubscription: buyerSub is Map<String, dynamic>
      //     ? SubscriptionInfo.fromJson(buyerSub)
      //     : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'role': role,
      'avatar_url': avatarUrl,
    };
  }
}

class SubscriptionInfo {
  final String plan;
  final int? listingLimit;
  final int? interestLimit;
  final int listingsUsed;
  final int interestsUsed;

  SubscriptionInfo({
    required this.plan,
    this.listingLimit,
    this.interestLimit,
    required this.listingsUsed,
    required this.interestsUsed,
  });

  factory SubscriptionInfo.fromJson(Map<String, dynamic> json) {
    return SubscriptionInfo(
      plan: json['plan'] as String,
      listingLimit: json['listing_limit'] as int?,
      interestLimit: json['interest_limit'] as int?,
      listingsUsed: json['listings_used'] as int? ?? 0,
      interestsUsed: json['interests_used'] as int? ?? 0,
    );
  }

  int get listingsRemaining {
    if (listingLimit == null) return -1; // unlimited
    return listingLimit! - listingsUsed;
  }

  int get interestsRemaining {
    if (interestLimit == null) return -1; // unlimited
    return interestLimit! - interestsUsed;
  }
}

class AuthResponse {
  final UserModel user;
  final SessionData session;

  AuthResponse({required this.user, required this.session});

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: UserModel.fromJson(json['user']),
      session: SessionData.fromJson(json['session']),
    );
  }
}

class SessionData {
  final String accessToken;
  final String refreshToken;

  SessionData({required this.accessToken, required this.refreshToken});

  factory SessionData.fromJson(Map<String, dynamic> json) {
    return SessionData(
      accessToken: json['access_token'] as String,
      refreshToken: json['refresh_token'] as String,
    );
  }
}
