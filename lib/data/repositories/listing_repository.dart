import '../models/listing_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';

class ListingRepository {
  final ApiService _apiService = ApiService();

  Future<List<ListingModel>> searchListings({
    required double latitude,
    required double longitude,
    double radiusKm = 50,
    String? category,
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _apiService.get(
      ApiConstants.listings,
      queryParameters: {
        'latitude': latitude,
        'longitude': longitude,
        'radius_km': radiusKm,
        if (category != null) 'category': category,
        'limit': limit,
        'offset': offset,
      },
    );

    final List<dynamic> data = response.data['data'];
    return data.map((json) => ListingModel.fromJson(json)).toList();
  }

  Future<ListingModel> getListingDetails(String id) async {
    final response = await _apiService.get('${ApiConstants.listings}/$id');
    return ListingModel.fromJson(response.data['data']);
  }

  Future<String> createListing({
    required String category,
    required String eventName,
    required String description,
    required int price,
    required int originalPrice,
    required int quantity,
    required double latitude,
    required double longitude,
    required String locationName,
    required double radiusKm,
    required DateTime eventDate,
    DateTime? expiresAt,
  }) async {
    final response = await _apiService.post(
      ApiConstants.listings,
      data: {
        'category': category,
        'event_name': eventName,
        'description': description,
        'price': price,
        'original_price': originalPrice,
        'quantity': quantity,
        'latitude': latitude,
        'longitude': longitude,
        'location_name': locationName,
        'radius_km': radiusKm,
        'event_date': eventDate.toIso8601String(),
        if (expiresAt != null) 'expires_at': expiresAt.toIso8601String(),
      },
      requiresAuth: true,
    );

    return response.data['data']['id'];
  }

  Future<List<ListingModel>> getMyListings() async {
    final response = await _apiService.get(
      ApiConstants.myListings,
      requiresAuth: true,
    );

    final List<dynamic> data = response.data['data'];
    return data.map((json) => ListingModel.fromJson(json)).toList();
  }

  Future<void> updateListing(
    String id, {
    int? price,
    int? quantity,
    String? status,
  }) async {
    await _apiService.patch(
      '${ApiConstants.listings}/$id',
      data: {
        if (price != null) 'price': price,
        if (quantity != null) 'quantity': quantity,
        if (status != null) 'status': status,
      },
      requiresAuth: true,
    );
  }

  Future<void> deleteListing(String id) async {
    await _apiService.delete(
      '${ApiConstants.listings}/$id',
      requiresAuth: true,
    );
  }
}
