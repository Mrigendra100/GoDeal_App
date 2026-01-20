import '../models/user_model.dart';
import '../services/api_service.dart';
import '../../core/constants/api_constants.dart';

class AuthRepository {
  final ApiService _apiService = ApiService();

  Future<AuthResponse> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String role,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.register,
        data: {
          'email': email,
          'password': password,
          'name': name,
          'phone': phone,
          'role': role,
        },
      );

      final authResponse = AuthResponse.fromJson(response.data);
      await _apiService.saveToken(
        authResponse.session.accessToken,
        authResponse.session.refreshToken,
      );

      return authResponse;
    } catch (e) {
      rethrow;
    }
  }

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.login,
        data: {'email': email, 'password': password},
      );

      final authResponse = AuthResponse.fromJson(response.data);
      await _apiService.saveToken(
        authResponse.session.accessToken,
        authResponse.session.refreshToken,
      );

      return authResponse;
    } catch (e) {
      rethrow;
    }
  }

  Future<UserModel> getCurrentUser() async {
    try {
      final response = await _apiService.get(
        ApiConstants.getMe,
        requiresAuth: true,
      );

      return UserModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> logout() async {
    try {
      await _apiService.clearTokens();
    } catch (e) {
      rethrow;
    }
  }

  Future<bool> isLoggedIn() async {
    try {
      final token = await _apiService.getAccessToken();
      return token != null;
    } catch (e) {
      rethrow;
    }
  }
}
