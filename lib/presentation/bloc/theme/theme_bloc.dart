import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'theme_event.dart';
import 'theme_state.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeState> {
  static const String _themeKey = 'is_light_mode';

  ThemeBloc() : super(const ThemeState(isLightMode: true)) {
    on<ThemeInitialized>(_onInitialized);
  }

  Future<void> _onInitialized(
    ThemeInitialized event,
    Emitter<ThemeState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final isLightMode = prefs.getBool(_themeKey) ?? true;
    emit(ThemeState(isLightMode: isLightMode));
  }

  Future<void> toggleTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final newMode = !state.isLightMode;
    await prefs.setBool(_themeKey, newMode);
    emit(ThemeState(isLightMode: newMode));
  }
}
