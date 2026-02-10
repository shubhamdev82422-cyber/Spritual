import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:spiritual_mantra_app/injection/dependency_injection.dart';
import 'package:spiritual_mantra_app/presentation/bloc/localization/localization_bloc.dart';
import 'package:spiritual_mantra_app/presentation/bloc/theme/theme_bloc.dart';
import 'package:spiritual_mantra_app/core/router/app_router.dart';
import 'package:spiritual_mantra_app/core/constants/route_constants.dart';
import 'package:spiritual_mantra_app/core/theme/app_theme.dart';
import 'package:spiritual_mantra_app/presentation/bloc/auth/auth_state.dart';

// Localization import - will be available after running: flutter gen-l10n

import 'l10n/app_localizations.dart';
import 'presentation/bloc/auth/auth_bloc.dart';
import 'presentation/bloc/localization/localization_state.dart';
import 'presentation/bloc/theme/theme_state.dart';

/// Global navigator key so we can navigate from anywhere (e.g. logout listener
/// in MaterialApp.builder, where context is not under the Navigator).
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup dependency injection
  await setupDependencyInjection();

  runApp(const SpiritualMantraApp());
}

class SpiritualMantraApp extends StatelessWidget {
  const SpiritualMantraApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<LocalizationBloc>(
          create: (_) => getIt<LocalizationBloc>(),
        ),
        BlocProvider<ThemeBloc>(
          create: (_) => getIt<ThemeBloc>(),
        ),
        BlocProvider<AuthBloc>(
          create: (_) => getIt<AuthBloc>(),
        ),
      ],
      child: BlocBuilder<LocalizationBloc, LocalizationState>(
        builder: (context, localizationState) {
          return BlocBuilder<ThemeBloc, ThemeState>(
            builder: (context, themeState) {
              return MaterialApp(
                navigatorKey: navigatorKey,
                title: 'Spiritual Mantra',
                debugShowCheckedModeBanner: false,

                // Theme
                theme: AppTheme.lightTheme,
                themeMode: ThemeMode.light, // MVP: Light theme only

                // Localization
                locale: Locale(localizationState.localeCode),
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('en', ''),
                  Locale('hi', ''),
                  Locale('gu', ''),
                  Locale('mr', ''), // Marathi – fallback to English
                  Locale('bn', ''), // Bengali – fallback to English
                  Locale('ta', ''), // Tamil – fallback to English
                  Locale('te', ''), // Telugu – fallback to English
                  Locale('kn', ''), // Kannada – fallback to English
                ],

                // Routing
                initialRoute: RouteConstants.splash,
                onGenerateRoute: AppRouter.generateRoute,
                builder: (context, child) {
                  return BlocListener<AuthBloc, AuthState>(
                    listenWhen: (prev, curr) => curr is AuthUnauthenticated,
                    listener: (context, state) {
                      if (state is AuthUnauthenticated) {
                        navigatorKey.currentState?.pushNamedAndRemoveUntil(
                          RouteConstants.login,
                          (route) => false,
                        );
                      }
                    },
                    child: MediaQuery(
                      data: MediaQuery.of(context).copyWith(
                        textScaler: const TextScaler.linear(1.0),
                      ),
                      child: child!,
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
