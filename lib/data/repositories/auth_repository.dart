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

    final authResponse = AuthResponse.fromJson(response.data['data']);
    await _apiService.saveToken(
      authResponse.session.accessToken,
      authResponse.session.refreshToken,
    );

    return authResponse;
  }

  Future<AuthResponse> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiService.post(
      ApiConstants.login,
      data: {'email': email, 'password': password},
    );

    final authResponse = AuthResponse.fromJson(response.data['data']);
    await _apiService.saveToken(
      authResponse.session.accessToken,
      authResponse.session.refreshToken,
    );

    return authResponse;
  }

  Future<UserModel> getCurrentUser() async {
    final response = await _apiService.get(
      ApiConstants.getMe,
      requiresAuth: true,
    );

    return UserModel.fromJson(response.data['data']);
  }

  Future<void> logout() async {
    await _apiService.clearTokens();
  }

  Future<bool> isLoggedIn() async {
    final token = await _apiService.getAccessToken();
    return token != null;
  }
}
