import 'package:equatable/equatable.dart';

class LocalizationState extends Equatable {
  final String localeCode;
  final String languageName;

  const LocalizationState({
    required this.localeCode,
    required this.languageName,
  });

  LocalizationState copyWith({
    String? localeCode,
    String? languageName,
  }) {
    return LocalizationState(
      localeCode: localeCode ?? this.localeCode,
      languageName: languageName ?? this.languageName,
    );
  }

  @override
  List<Object?> get props => [localeCode, languageName];
}
