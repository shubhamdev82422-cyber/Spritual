# Flutter App Setup Guide

## 🚀 Initial Setup

### 1. Create Flutter Project

```bash
cd /Users/mac/Downloads/Projects/spritual/mobile
flutter create .
```

### 2. Update pubspec.yaml

Replace the dependencies section with:

```yaml
dependencies:
  flutter:
    sdk: flutter

  # State Management - BLoC
  flutter_bloc: ^8.1.3
  equatable: ^2.0.5
  
  # Navigation - go_router
  go_router: ^12.1.3
  
  # HTTP & API
  dio: ^5.4.0
  retrofit: ^4.0.3
  json_annotation: ^4.8.1
  
  # Local Storage
  shared_preferences: ^2.2.2
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  
  # Authentication
  flutter_secure_storage: ^9.0.0
  
  # AdMob
  google_mobile_ads: ^4.0.0
  
  # In-App Purchases
  in_app_purchase: ^3.1.11
  
  # UI Components
  flutter_svg: ^2.0.9
  cached_network_image: ^3.3.0
  shimmer: ^3.0.0
  lottie: ^2.7.0
  
  # Utils
  intl: ^0.19.0
  uuid: ^4.2.1
  connectivity_plus: ^5.0.2
  
  # Audio
  just_audio: ^0.9.36
  audio_service: ^0.18.10
  
  # Notifications
  flutter_local_notifications: ^16.3.0
  
  # Dependency Injection
  get_it: ^7.6.4

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.1
  bloc_test: ^9.1.5
  mockito: ^5.4.4
  build_runner: ^2.4.7
  json_serializable: ^6.7.1
  hive_generator: ^2.0.1
```

Then run:
```bash
flutter pub get
```

### 3. Create Folder Structure

```bash
cd lib

# Core
mkdir -p core/{constants,theme,utils,services,router}

# Data
mkdir -p data/{models,repositories,datasources/{remote,local},network}

# Presentation
mkdir -p presentation/{screens/{auth/{login,register,forgot_password},home,problem_flow/{problem_selection,reflection_questions,spiritual_path},mantra/{mantra_list,mantra_detail,mantra_browse},sadhna/{sadhna_list,sadhna_detail,start_sadhna},chanting,progress,subscription,profile},bloc/{auth,mantra,sadhna,subscription,ad,app},widgets/{common,mantra,ads}}

# Injection
mkdir -p injection

# Test
cd ..
mkdir -p test/{bloc,mocks}
```

### 4. Set Up Basic Files

Create these initial files:

#### `lib/core/constants/api_constants.dart`
```dart
class ApiConstants {
  static const String baseUrl = 'http://localhost:3000/api';
  // For physical device: 'http://YOUR_IP:3000/api'
}
```

#### `lib/core/constants/route_constants.dart`
```dart
class RouteConstants {
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String mantras = '/mantras';
  static const String sadhna = '/sadhna';
  // ... more routes
}
```

#### `lib/core/router/app_router.dart`
```dart
import 'package:go_router/go_router.dart';
import 'package:spiritual_mantra_app/presentation/screens/auth/login/login_screen.dart';
import 'package:spiritual_mantra_app/presentation/screens/home/home_screen.dart';

class AppRouter {
  static GoRouter getRouter() {
    return GoRouter(
      initialLocation: '/login',
      routes: [
        GoRoute(
          path: '/login',
          name: 'login',
          builder: (context, state) => LoginScreen(),
        ),
        GoRoute(
          path: '/home',
          name: 'home',
          builder: (context, state) => HomeScreen(),
        ),
        // Add more routes as you build screens
      ],
    );
  }
}
```

#### `lib/app.dart`
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spiritual_mantra_app/core/router/app_router.dart';
import 'package:spiritual_mantra_app/core/theme/app_theme.dart';
import 'package:spiritual_mantra_app/injection/dependency_injection.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        // Add BLoC providers here
      ],
      child: MaterialApp.router(
        title: 'Spiritual Mantra',
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        routerConfig: AppRouter.getRouter(),
      ),
    );
  }
}
```

#### `lib/main.dart`
```dart
import 'package:flutter/material.dart';
import 'package:spiritual_mantra_app/app.dart';
import 'package:spiritual_mantra_app/injection/dependency_injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Setup dependency injection
  await setupDependencyInjection();
  
  runApp(const App());
}
```

#### `lib/injection/dependency_injection.dart`
```dart
import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final getIt = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // Services
  getIt.registerSingleton<Dio>(Dio());
  
  // Repositories will be added here
  
  // BLoCs will be added here
}
```

### 5. Update main.dart

Replace the default `main.dart` with the one above.

---

## 📝 Next Steps

1. **Follow Sprint 0** from `MOBILE_APP_PLAN.md`
2. **Implement Auth BLoC** (see `FLUTTER_BLOC_PLAN.md` for examples)
3. **Create Login Screen** with BLoC integration
4. **Set up Navigation** with go_router

---

## ✅ Verification

After setup, you should have:
- ✅ Flutter project created
- ✅ Dependencies installed
- ✅ Folder structure created
- ✅ Basic router setup
- ✅ Dependency injection setup
- ✅ App running (even if screens are empty)

---

## 🎯 Ready to Build!

Start with Sprint 0 tasks and follow the BLoC pattern examples in `FLUTTER_BLOC_PLAN.md`.
