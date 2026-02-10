import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/constants/language_constants.dart';
import 'localization_event.dart';
import 'localization_state.dart';

class LocalizationBloc extends Bloc<LocalizationEvent, LocalizationState> {
  static const String _localeKey = 'selected_locale';

  LocalizationBloc()
      : super(const LocalizationState(
          localeCode: 'en',
          languageName: 'English',
        )) {
    on<LocalizationInitialized>(_onInitialized);
    on<LocalizationChanged>(_onChanged);
  }

  Future<void> _onInitialized(
    LocalizationInitialized event,
    Emitter<LocalizationState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    final savedLocale = prefs.getString(_localeKey);

    if (savedLocale != null) {
      final languageName = _getLanguageName(savedLocale);
      emit(LocalizationState(
        localeCode: savedLocale,
        languageName: languageName,
      ));
    }
  }

  Future<void> _onChanged(
    LocalizationChanged event,
    Emitter<LocalizationState> emit,
  ) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, event.localeCode);

    final languageName = _getLanguageName(event.localeCode);
    emit(LocalizationState(
      localeCode: event.localeCode,
      languageName: languageName,
    ));
  }

  String _getLanguageName(String localeCode) {
    final lang = AppLanguage.supported
        .where((l) => l.localeCode == localeCode)
        .firstOrNull;
    return lang?.displayName ?? 'English';
  }
}
