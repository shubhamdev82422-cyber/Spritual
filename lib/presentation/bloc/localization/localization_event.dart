import 'package:equatable/equatable.dart';

abstract class LocalizationEvent extends Equatable {
  const LocalizationEvent();

  @override
  List<Object?> get props => [];
}

class LocalizationChanged extends LocalizationEvent {
  final String localeCode;

  const LocalizationChanged(this.localeCode);

  @override
  List<Object?> get props => [localeCode];
}

class LocalizationInitialized extends LocalizationEvent {
  const LocalizationInitialized();
}
