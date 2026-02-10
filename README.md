# Spiritual Mantra App - Flutter Mobile

Flutter mobile application with BLoC state management, localization, and beautiful animations.

## 🎨 Features

- ✅ **BLoC State Management** - Clean architecture with flutter_bloc
- ✅ **Built-in Navigation** - Flutter Navigator (no go_router)
- ✅ **Localization** - English, Hindi, Gujarati support
- ✅ **Theme** - Saffron/Bhagwa color scheme with Material 3
- ✅ **Animations** - Beautiful animations using flutter_animate
- ✅ **Material 3** - Latest Material Design

## 🚀 Setup

```bash
# Install dependencies
flutter pub get

# Generate localization files
flutter gen-l10n

# Run the app
flutter run
```

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/      # App constants
│   ├── theme/          # Colors, text styles, theme
│   ├── utils/          # Helper functions
│   ├── services/       # API services
│   ├── router/         # Navigation router
│   └── animations/     # Animation helpers
├── data/
│   ├── models/         # Data models
│   ├── repositories/   # Repository pattern
│   └── datasources/    # Remote & local data sources
├── presentation/
│   ├── screens/        # UI screens
│   ├── bloc/          # BLoC state management
│   └── widgets/       # Reusable widgets
└── injection/         # Dependency injection
```

## 🌍 Localization

Supported languages:
- English (en)
- Hindi (hi)
- Gujarati (gu)

ARB files are in `l10n/` directory.

## 🎨 Theme

- **Primary:** Saffron/Bhagwa (#FF9933)
- **Secondary:** White (#FFFFFF)
- **Accent:** Deep Brown/Gold (#8B4513)

## 📝 Next Steps

1. Complete Auth BLoC implementation
2. Create repository layer
3. Implement API service
4. Build remaining screens
5. Add AdMob integration
6. Add subscription system
