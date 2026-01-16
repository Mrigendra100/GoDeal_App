import '../models/interest_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';

class InterestRepository {
  final ApiService _apiService = ApiService();

  Future<String> createInterest({
    required String listingId,
    String? message,
  }) async {
    final response = await _apiService.post(
      ApiConstants.interests,
      data: {'listing_id': listingId, if (message != null) 'message': message},
      requiresAuth: true,
    );

    return response.data['data']['id'];
  }

  Future<List<InterestModel>> getReceivedInterests() async {
    final response = await _apiService.get(
      ApiConstants.receivedInterests,
      requiresAuth: true,
    );

    final List<dynamic> data = response.data['data'];
    return data.map((json) => InterestModel.fromJson(json)).toList();
  }

  Future<List<InterestModel>> getSentInterests() async {
    final response = await _apiService.get(
      ApiConstants.sentInterests,
      requiresAuth: true,
    );

    final List<dynamic> data = response.data['data'];
    return data.map((json) => InterestModel.fromJson(json)).toList();
  }

  Future<void> acceptInterest(String id) async {
    await _apiService.post(
      '${ApiConstants.interests}/$id/accept',
      requiresAuth: true,
    );
  }

  Future<void> rejectInterest(String id) async {
    await _apiService.post(
      '${ApiConstants.interests}/$id/reject',
      requiresAuth: true,
    );
  }
}
