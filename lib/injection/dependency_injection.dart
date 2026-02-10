import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../core/services/api_service.dart';
import '../core/services/media_picker_service.dart';
import '../data/repositories/auth_repository.dart';
import '../data/repositories/media_repository.dart';
import '../presentation/bloc/localization/localization_bloc.dart';
import '../presentation/bloc/localization/localization_event.dart';
import '../presentation/bloc/theme/theme_bloc.dart';
import '../presentation/bloc/theme/theme_event.dart';
import '../presentation/bloc/auth/auth_bloc.dart';
import '../presentation/bloc/auth/auth_event.dart';

final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton<SharedPreferences>(sharedPreferences);

  const secureStorage = FlutterSecureStorage();
  getIt.registerSingleton<FlutterSecureStorage>(secureStorage);

  // Services
  getIt.registerSingleton<ApiService>(ApiService());
  getIt.registerSingleton<MediaPickerService>(MediaPickerService());

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepository(getIt<ApiService>()),
  );
  getIt.registerLazySingleton<MediaRepository>(
    () => MediaRepository(getIt<ApiService>()),
  );

  // BLoCs
  getIt.registerFactory<LocalizationBloc>(
    () => LocalizationBloc()..add(const LocalizationInitialized()),
  );

  getIt.registerFactory<ThemeBloc>(
    () => ThemeBloc()..add(const ThemeInitialized()),
  );

  getIt.registerFactory<AuthBloc>(
    () => AuthBloc(
      authRepository: getIt<AuthRepository>(),
      storage: getIt<FlutterSecureStorage>(),
      prefs: getIt<SharedPreferences>(),
    )..add(AuthCheckRequested()),
  );
}
