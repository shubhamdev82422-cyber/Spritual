import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../data/repositories/auth_repository.dart';
import '../../../../data/models/auth_models.dart';
import '../../../../core/errors/api_error.dart';
import 'auth_event.dart';
import 'auth_state.dart';

/// Key for storing logged-in user JSON in SharedPreferences (local storage).
/// Used to restore session without calling auth/me on every app start.
const String _authUserKey = 'auth_user';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;
  final FlutterSecureStorage storage;
  final SharedPreferences prefs;

  AuthBloc({
    required this.authRepository,
    required this.storage,
    required this.prefs,
  }) : super(AuthInitial()) {
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthCheckRequested>(_onCheckRequested);
    on<AuthProfileRefreshRequested>(_onProfileRefreshRequested);
    on<AuthUpdateProfileRequested>(_onUpdateProfileRequested);
  }

  Future<void> _saveUser(UserModel user) async {
    await prefs.setString(_authUserKey, jsonEncode(user.toJson()));
  }

  Future<void> _clearStoredUser() async {
    await prefs.remove(_authUserKey);
  }

  UserModel? _getStoredUser() {
    final json = prefs.getString(_authUserKey);
    if (json == null) return null;
    try {
      return UserModel.fromJson(
        Map<String, dynamic>.from(jsonDecode(json) as Map),
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final response = await authRepository.login(
        LoginRequest(
          email: event.email,
          password: event.password,
        ),
      );

      // Store tokens securely
      await storage.write(key: 'accessToken', value: response.accessToken);
      await storage.write(key: 'refreshToken', value: response.refreshToken);
      // Store user in local storage so we can restore session without auth/me
      await _saveUser(response.user);

      emit(AuthAuthenticated(response.user));
    } on ApiError catch (e) {
      emit(AuthError(e.message, code: e.code));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(AuthLoading());
    try {
      final response = await authRepository.register(
        RegisterRequest(
          email: event.email,
          password: event.password,
          name: event.name,
          phone: event.phone,
          birthDate: event.birthDate,
          birthTime: event.birthTime,
          gender: event.gender,
        ),
      );

      // Store tokens securely
      await storage.write(key: 'accessToken', value: response.accessToken);
      await storage.write(key: 'refreshToken', value: response.refreshToken);
      // Store user in local storage so we can restore session without auth/me
      await _saveUser(response.user);

      emit(AuthAuthenticated(response.user));
    } on ApiError catch (e) {
      emit(AuthError(e.message, code: e.code));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      await authRepository.logout();
    } catch (e) {
      // Logout locally even if API call fails
    } finally {
      // Clear tokens and stored user
      await storage.delete(key: 'accessToken');
      await storage.delete(key: 'refreshToken');
      await _clearStoredUser();
      emit(AuthUnauthenticated());
    }
  }

  /// Restores auth state from local storage only (no auth/me call).
  /// If access token and stored user exist, emits [AuthAuthenticated] and app
  /// can redirect to home immediately. Token is still validated on first API
  /// call (e.g. 401 → refresh or logout).
  Future<void> _onCheckRequested(
    AuthCheckRequested event,
    Emitter<AuthState> emit,
  ) async {
    try {
      final token = await storage.read(key: 'accessToken');
      if (token == null) {
        emit(AuthUnauthenticated());
        return;
      }
      final user = _getStoredUser();
      if (user != null) {
        emit(AuthAuthenticated(user));
        return;
      }
      // Token exists but no cached user (e.g. first launch after upgrade)
      try {
        final user = await authRepository.getCurrentUser();
        await _saveUser(user);
        emit(AuthAuthenticated(user));
      } catch (_) {
        await storage.delete(key: 'accessToken');
        await storage.delete(key: 'refreshToken');
        await _clearStoredUser();
        emit(AuthUnauthenticated());
      }
    } catch (e) {
      await storage.delete(key: 'accessToken');
      await storage.delete(key: 'refreshToken');
      await _clearStoredUser();
      emit(AuthUnauthenticated());
    }
  }

  Future<void> _onProfileRefreshRequested(
    AuthProfileRefreshRequested event,
    Emitter<AuthState> emit,
  ) async {
    if (state is! AuthAuthenticated) return;
    try {
      final user = await authRepository.getCurrentUser();
      await _saveUser(user);
      emit(AuthAuthenticated(user));
    } catch (_) {
      // Keep current state on refresh failure
    }
  }

  Future<void> _onUpdateProfileRequested(
    AuthUpdateProfileRequested event,
    Emitter<AuthState> emit,
  ) async {
    final current = state;
    if (current is! AuthAuthenticated) return;
    emit(AuthLoading());
    try {
      final request = UpdateProfileRequest(
        name: event.name,
        phone: event.phone,
        avatarUrl: event.avatarUrl,
        birthDate: event.birthDate,
        birthTime: event.birthTime,
      );
      final user = await authRepository.updateProfile(request);
      await _saveUser(user);
      emit(AuthAuthenticated(user));
    } on ApiError catch (e) {
      emit(AuthError(e.message, code: e.code));
      emit(AuthAuthenticated(current.user)); // Restore so form can retry
    } catch (e) {
      emit(AuthError(e.toString()));
      emit(AuthAuthenticated(current.user));
    }
  }
}
