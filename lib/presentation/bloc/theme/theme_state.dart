import 'package:equatable/equatable.dart';

class ThemeState extends Equatable {
  final bool isLightMode;

  const ThemeState({
    required this.isLightMode,
  });

  ThemeState copyWith({
    bool? isLightMode,
  }) {
    return ThemeState(
      isLightMode: isLightMode ?? this.isLightMode,
    );
  }

  @override
  List<Object?> get props => [isLightMode];
}
