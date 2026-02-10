/// User Model
class UserModel {
  final String id;
  final String email;
  final String? name;
  final String? phone;
  final String? avatarUrl;
  final String? birthDate; // YYYY-MM-DD from API
  final String? birthTime; // HH:mm (24-hour)
  final String? gender; // male, female, other
  final bool isPremium;
  final DateTime? premiumExpiresAt;
  final DateTime createdAt;
  final DateTime updatedAt;

  UserModel({
    required this.id,
    required this.email,
    this.name,
    this.phone,
    this.avatarUrl,
    this.birthDate,
    this.birthTime,
    this.gender,
    required this.isPremium,
    this.premiumExpiresAt,
    required this.createdAt,
    required this.updatedAt,
  });

  /// Parses from API JSON. Auth responses (login/register) may omit
  /// createdAt/updatedAt; those default to [DateTime.now].
  /// birthDate from API may be ISO string; we store YYYY-MM-DD for display.
  factory UserModel.fromJson(Map<String, dynamic> json) {
    final now = DateTime.now();
    String? birthDateStr = json['birthDate'] as String?;
    if (birthDateStr != null && birthDateStr.length > 10) {
      birthDateStr = birthDateStr.substring(0, 10);
    }
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String?,
      phone: json['phone'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      birthDate: birthDateStr,
      birthTime: json['birthTime'] as String?,
      gender: json['gender'] as String?,
      isPremium: json['isPremium'] as bool? ?? false,
      premiumExpiresAt: json['premiumExpiresAt'] != null
          ? DateTime.tryParse(json['premiumExpiresAt'].toString())
          : null,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString()) ?? now
          : now,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString()) ?? now
          : now,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'phone': phone,
      'avatarUrl': avatarUrl,
      'birthDate': birthDate,
      'birthTime': birthTime,
      'gender': gender,
      'isPremium': isPremium,
      'premiumExpiresAt': premiumExpiresAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}

/// Auth Response Model
class AuthResponse {
  final UserModel user;
  final String accessToken;
  final String refreshToken;

  AuthResponse({
    required this.user,
    required this.accessToken,
    required this.refreshToken,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: UserModel.fromJson(json['user']),
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'user': user.toJson(),
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }
}

/// Login Request Model
class LoginRequest {
  final String email;
  final String password;

  LoginRequest({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}

/// Register Request Model
class RegisterRequest {
  final String email;
  final String password;
  final String? name;
  final String? phone;
  final String? birthDate; // Format: YYYY-MM-DD
  final String? birthTime; // Format: HH:mm (24-hour)
  final String? gender; // "male", "female", "other"

  RegisterRequest({
    required this.email,
    required this.password,
    this.name,
    this.phone,
    this.birthDate,
    this.birthTime,
    this.gender,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      if (name != null && name!.isNotEmpty) 'name': name,
      if (phone != null && phone!.isNotEmpty) 'phone': phone,
      if (birthDate != null && birthDate!.isNotEmpty) 'birthDate': birthDate,
      if (birthTime != null && birthTime!.isNotEmpty) 'birthTime': birthTime,
      if (gender != null && gender!.isNotEmpty) 'gender': gender,
    };
  }
}

/// Update Profile Request Model
/// Gender is not included; it is set at registration only and cannot be updated.
class UpdateProfileRequest {
  final String? name;
  final String? phone;
  final String? avatarUrl;
  final String? birthDate; // YYYY-MM-DD
  final String? birthTime; // HH:mm (24-hour)

  UpdateProfileRequest({
    this.name,
    this.phone,
    this.avatarUrl,
    this.birthDate,
    this.birthTime,
  });

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (name != null && name!.isNotEmpty) map['name'] = name;
    if (phone != null) map['phone'] = phone!.isEmpty ? null : phone;
    if (avatarUrl != null)
      map['avatarUrl'] = avatarUrl!.isEmpty ? null : avatarUrl;
    if (birthDate != null)
      map['birthDate'] = birthDate!.isEmpty ? null : birthDate;
    if (birthTime != null)
      map['birthTime'] = birthTime!.isEmpty ? null : birthTime;
    return map;
  }
}

/// Refresh Token Request Model
class RefreshTokenRequest {
  final String refreshToken;

  RefreshTokenRequest({required this.refreshToken});

  Map<String, dynamic> toJson() {
    return {
      'refreshToken': refreshToken,
    };
  }
}

/// Refresh Token Response Model
class RefreshTokenResponse {
  final String accessToken;

  RefreshTokenResponse({required this.accessToken});

  factory RefreshTokenResponse.fromJson(Map<String, dynamic> json) {
    return RefreshTokenResponse(
      accessToken: json['accessToken'] as String,
    );
  }
}
