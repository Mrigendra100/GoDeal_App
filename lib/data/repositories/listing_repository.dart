import 'package:dio/dio.dart';
import '../models/listing_model.dart';
import '../models/category_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';

class ListingRepository {
  final ApiService _apiService = ApiService();

  Future<List<ListingModel>> searchListings({
    required double latitude,
    required double longitude,
    double radiusKm = 50,
    String? category,
    String? search,
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final response = await _apiService.get(
        ApiConstants.listings,
        queryParameters: {
          'latitude': latitude,
          'longitude': longitude,
          'radius_km': radiusKm,
          if (category != null) 'category': category,
          if (search != null && search.isNotEmpty) 'search': search,
          'limit': limit,
          'offset': offset,
        },
      );

      final List<dynamic> data = response.data;
      final results = data.map((json) => ListingModel.fromJson(json)).toList();

      return results;
    } catch (e) {
      // Log the error for debugging
      print('Error searching listings: $e');

      // Re-throw the exception to let the provider handle it
      rethrow;
    }
  }

  Future<ListingModel> getListingDetails(String id) async {
    final response = await _apiService.get('${ApiConstants.listings}/$id');
    return ListingModel.fromJson(response.data);
  }

  Future<List<ListingModel>> getAllListings({
    String? category,
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _apiService.get(
      ApiConstants.allListings,
      queryParameters: {
        if (category != null) 'category': category,
        'limit': limit,
        'offset': offset,
      },
    );

    final List<dynamic> data = response.data;
    return data.map((json) => ListingModel.fromJson(json)).toList();
  }

  Future<Map<String, dynamic>> createListing({
    required String categoryId,
    required String eventName,
    String? description,
    required int price,
    int? originalPrice,
    int quantity = 1,
    required double latitude,
    required double longitude,
    String? locationName,
    double radiusKm = 5,
    required DateTime eventDate,
    required DateTime expiresAt,
    List<String>? imagePaths, // Multiple image file paths (max 4)
  }) async {
    final Map<String, dynamic> formData = {
      'category_id': categoryId,
      'event_name': eventName,
      if (description != null) 'description': description,
      'price': price.toString(),
      if (originalPrice != null) 'original_price': originalPrice.toString(),
      'quantity': quantity.toString(),
      'latitude': latitude.toString(),
      'longitude': longitude.toString(),
      if (locationName != null) 'location_name': locationName,
      'radius_km': radiusKm.toString(),
      'event_date': eventDate.toIso8601String(),
      'expires_at': expiresAt.toIso8601String(),
    };

    // Add multiple images if provided (max 4)
    if (imagePaths != null && imagePaths.isNotEmpty) {
      final images = <MultipartFile>[];
      for (final path in imagePaths.take(4)) {
        images.add(await MultipartFile.fromFile(path));
      }
      formData['images'] = images;
    }

    final response = await _apiService.postMultipart(
      ApiConstants.listings,
      data: formData,
      requiresAuth: true,
    );

    // Response format: { "id": "...", "image_urls": [...], "ticket_image_url": "..." }
    return {
      'id': response.data['id'],
      'ticket_image_url': response.data['ticket_image_url'],
      'image_urls': response.data['image_urls'],
    };
  }

  Future<List<CategoryModel>> getCategories() async {
    final response = await _apiService.get(
      ApiConstants.categories,
      requiresAuth: true,
    );

    final List<dynamic> data = response.data;
    return data.map((json) => CategoryModel.fromJson(json)).toList();
  }

  Future<CategoryModel> getCategoryById(String id) async {
    final response = await _apiService.get(
      ApiConstants.categoryById(id),
      requiresAuth: true,
    );

    return CategoryModel.fromJson(response.data);
  }

  Future<List<ListingModel>> getListingsByCategory(
    String categoryId, {
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _apiService.get(
      ApiConstants.categoryListings(categoryId),
      queryParameters: {'limit': limit, 'offset': offset},
      requiresAuth: true,
    );

    final List<dynamic> data = response.data;
    return data.map((json) => ListingModel.fromJson(json)).toList();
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
