class InterestModel {
  final String id;
  final ListingInfo listing;
  final BuyerInfo? buyer; // null for sent interests
  final SellerContact? sellerContact; // null until accepted
  final String status; // pending, accepted, rejected
  final String? message;
  final DateTime createdAt;
  final bool contactRevealed;

  InterestModel({
    required this.id,
    required this.listing,
    this.buyer,
    this.sellerContact,
    required this.status,
    this.message,
    required this.createdAt,
    required this.contactRevealed,
  });

  factory InterestModel.fromJson(Map<String, dynamic> json) {
    return InterestModel(
      id: json['id'] as String,
      listing: ListingInfo.fromJson(json['listing']),
      buyer: json['buyer'] != null ? BuyerInfo.fromJson(json['buyer']) : null,
      sellerContact: json['seller_contact'] != null
          ? SellerContact.fromJson(json['seller_contact'])
          : null,
      status: json['status'] as String,
      message: json['message'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      contactRevealed: json['contact_revealed'] as bool? ?? false,
    );
  }

  bool get isPending => status == 'pending';
  bool get isAccepted => status == 'accepted';
  bool get isRejected => status == 'rejected';

  String get timeAgoText {
    final duration = DateTime.now().difference(createdAt);
    if (duration.inMinutes < 60) return '${duration.inMinutes} minutes ago';
    if (duration.inHours < 24) return '${duration.inHours} hours ago';
    return '${duration.inDays} days ago';
  }
}

class ListingInfo {
  final String id;
  final String eventName;
  final int price;
  final String? imageUrl;
  final int quantity;

  ListingInfo({
    required this.id,
    required this.eventName,
    required this.price,
    this.imageUrl,
    required this.quantity,
  });

  factory ListingInfo.fromJson(Map<String, dynamic> json) {
    return ListingInfo(
      id: json['id'] as String,
      eventName: json['event_name'] as String,
      price: json['price'] as int,
      imageUrl: json['ticket_image_url'] as String?,
      quantity: json['quantity'] as int? ?? 1,
    );
  }
}

class BuyerInfo {
  final String id;
  final String name;

  BuyerInfo({required this.id, required this.name});

  factory BuyerInfo.fromJson(Map<String, dynamic> json) {
    return BuyerInfo(id: json['id'] as String, name: json['name'] as String);
  }
}

class SellerContact {
  final String name;
  final String phone;

  SellerContact({required this.name, required this.phone});

  factory SellerContact.fromJson(Map<String, dynamic> json) {
    return SellerContact(
      name: json['name'] as String,
      phone: json['phone'] as String,
    );
  }
}
