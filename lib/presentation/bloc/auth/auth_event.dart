import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => [];
}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;

  const AuthLoginRequested({
    required this.email,
    required this.password,
  });

  @override
  List<Object?> get props => [email, password];
}

class AuthRegisterRequested extends AuthEvent {
  final String email;
  final String password;
  final String? name;
  final String? phone;
  final String? birthDate; // Format: YYYY-MM-DD
  final String? birthTime; // Format: HH:mm (24-hour)
  final String? gender; // "male", "female", "other"

  const AuthRegisterRequested({
    required this.email,
    required this.password,
    this.name,
    this.phone,
    this.birthDate,
    this.birthTime,
    this.gender,
  });

  @override
  List<Object?> get props =>
      [email, password, name, phone, birthDate, birthTime, gender];
}

class AuthLogoutRequested extends AuthEvent {}

class AuthCheckRequested extends AuthEvent {}

/// Fetch profile from API and update state (e.g. when opening profile screen).
class AuthProfileRefreshRequested extends AuthEvent {}

/// Update profile via API; on success updates state and local storage.
class AuthUpdateProfileRequested extends AuthEvent {
  final String? name;
  final String? phone;
  final String? avatarUrl;
  final String? birthDate;
  final String? birthTime;

  const AuthUpdateProfileRequested({
    this.name,
    this.phone,
    this.avatarUrl,
    this.birthDate,
    this.birthTime,
  });

  @override
  List<Object?> get props => [name, phone, avatarUrl, birthDate, birthTime];
}
