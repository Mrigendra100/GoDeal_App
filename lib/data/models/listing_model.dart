import 'package:godeal/data/models/category_model.dart';

class ListingModel {
  final String id;
  final SellerInfo seller;
  final CategoryModel category; // concert, sports, theater, movie, other
  final String eventName;
  final String? description;
  final int price;
  final int? originalPrice;
  final int quantity;
  final LocationInfo? location;
  final String locationName;
  final double radiusKm;
  final DateTime eventDate;
  final String? ticketImageUrl;
  final List<String>? imageUrls; // Multiple image URLs
  final String status; // active, sold, expired
  final double? distanceKm;
  final DateTime createdAt;
  final int? interestsCount;
  final int? viewsCount;

  ListingModel({
    required this.id,
    required this.seller,
    required this.category,
    required this.eventName,
    this.description,
    required this.price,
    this.originalPrice,
    required this.quantity,
    this.location,
    required this.locationName,
    required this.radiusKm,
    required this.eventDate,
    this.ticketImageUrl,
    this.imageUrls,
    required this.status,
    this.distanceKm,
    required this.createdAt,
    this.interestsCount,
    this.viewsCount,
  });

  factory ListingModel.fromJson(Map<String, dynamic> json) {
    return ListingModel(
      id: json['id'] as String,
      seller: SellerInfo.fromJson(json['seller']),
      category: CategoryModel.fromJson(json['category']),
      eventName: json['event_name'] as String,
      description: json['description'] as String?,
      price: json['price'] as int,
      originalPrice: json['original_price'] as int?,
      quantity: json['quantity'] as int,
      location: json['location'] is Map<String, dynamic>
          ? LocationInfo.fromJson(json['location'])
          : null,
      locationName: json['location_name'] as String,
      radiusKm: (json['radius_km'] as num).toDouble(),
      eventDate: DateTime.parse(json['event_date'] as String),
      ticketImageUrl: json['ticket_image_url'] as String?,
      imageUrls: json['image_urls'] != null
          ? List<String>.from(json['image_urls'] as List)
          : null,
      status: json['status'] as String,
      distanceKm: json['distance_km'] != null
          ? (json['distance_km'] as num).toDouble()
          : null,
      createdAt: DateTime.parse(json['created_at'] as String),
      interestsCount: json['interests_count'] as int?,
      viewsCount: json['views_count'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'category': category,
      'event_name': eventName,
      'description': description,
      'price': price,
      'original_price': originalPrice,
      'quantity': quantity,
      // 'latitude': location.latitude,
      // 'longitude': location.longitude,
      'location_name': locationName,
      'radius_km': radiusKm,
      'event_date': eventDate.toIso8601String(),
    };
  }

  int get discountPercentage {
    if (originalPrice == null || originalPrice == 0) return 0;
    return (((originalPrice! - price) / originalPrice!) * 100).round();
  }

  bool get hasDiscount => originalPrice != null && price < originalPrice!;

  Duration get timeUntilEvent => eventDate.difference(DateTime.now());

  String get timeLeftText {
    final duration = timeUntilEvent;
    if (duration.isNegative) return 'Expired';
    if (duration.inHours < 24) return '${duration.inHours}h left';
    if (duration.inDays < 7) return '${duration.inDays}d left';
    return '${(duration.inDays / 7).floor()}w left';
  }
}

class SellerInfo {
  final String id;
  final String name;

  SellerInfo({required this.id, required this.name});

  factory SellerInfo.fromJson(Map<String, dynamic> json) {
    return SellerInfo(id: json['id'] as String, name: json['name'] as String);
  }
}

class LocationInfo {
  final double latitude;
  final double longitude;

  LocationInfo({required this.latitude, required this.longitude});

  factory LocationInfo.fromJson(Map<String, dynamic> json) {
    return LocationInfo(
      latitude: (json['latitude'] as num).toDouble(),
      longitude: (json['longitude'] as num).toDouble(),
    );
  }
}
