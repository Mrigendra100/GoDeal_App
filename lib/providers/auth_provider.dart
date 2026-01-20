import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'auth_state.dart';
import '../data/models/user_model.dart';
import '../data/repositories/auth_repository.dart';

part 'auth_provider.g.dart';

final authRepositoryProvider = Provider((ref) => AuthRepository());

@riverpod
class Auth extends _$Auth {
  late final AuthRepository _authRepository;

  @override
  AuthState build() {
    _authRepository = ref.read(authRepositoryProvider);
    _checkAuth();
    return const AuthState.initial();
  }

  Future<void> _checkAuth() async {
    state = const AuthState.loading();
    try {
      final isLoggedIn = await _authRepository.isLoggedIn();
      if (isLoggedIn) {
        final user = await _authRepository.getCurrentUser();
        state = AuthState.authenticated(user);
      } else {
        state = const AuthState.unauthenticated();
      }
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> login({required String email, required String password}) async {
    state = const AuthState.loading();
    try {
      final authResponse = await _authRepository.login(
        email: email,
        password: password,
      );
      state = AuthState.authenticated(authResponse.user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String role,
  }) async {
    state = const AuthState.loading();
    try {
      final authResponse = await _authRepository.register(
        email: email,
        password: password,
        name: name,
        phone: phone,
        role: role,
      );
      state = AuthState.authenticated(authResponse.user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  Future<void> logout() async {
    await _authRepository.logout();
    state = const AuthState.unauthenticated();
  }

  Future<void> refreshUser() async {
    try {
      final user = await _authRepository.getCurrentUser();
      state = AuthState.authenticated(user);
    } catch (e) {
      state = AuthState.error(e.toString());
    }
  }

  UserModel? get currentUser {
    return state.maybeWhen(authenticated: (user) => user, orElse: () => null);
  }

  bool get isAuthenticated {
    return state.maybeWhen(authenticated: (_) => true, orElse: () => false);
  }
}
