# Flutter Setup Commands Guide

## 🚀 Complete Setup Commands

Run these commands in order to set up your Flutter project completely:

### Option 1: Run Setup Script (Recommended)

```bash
cd mobile
chmod +x setup.sh
./setup.sh
```

### Option 2: Run Commands Manually

```bash
cd mobile

# 1. Clean Flutter project (removes build artifacts)
flutter clean

# 2. Get all dependencies
flutter pub get

# 3. Generate localization files (IMPORTANT!)
flutter gen-l10n

# 4. Run build_runner for code generation (if using json_serializable, hive_generator, etc.)
flutter pub run build_runner build --delete-conflicting-outputs

# 5. Analyze code for errors
flutter analyze
```

---

## 📋 Command Breakdown

### 1. `flutter clean`
- Removes build artifacts and cached files
- Cleans `.dart_tool/`, `build/` directories
- **Run this first** if you're having build issues

### 2. `flutter pub get`
- Downloads and installs all dependencies from `pubspec.yaml`
- Creates `pubspec.lock` file
- **Required** after adding/updating dependencies

### 3. `flutter gen-l10n`
- **CRITICAL** - Generates localization files
- Creates files in `.dart_tool/flutter_gen/gen_l10n/`
- Generates `AppLocalizations` class
- **Must run** after creating/updating ARB files

### 4. `flutter pub run build_runner build --delete-conflicting-outputs`
- Generates code for:
  - `json_serializable` (JSON serialization)
  - `hive_generator` (Hive adapters)
  - `retrofit` (API client code)
- `--delete-conflicting-outputs` removes old generated files
- **Run this** if you're using code generation packages

### 5. `flutter analyze`
- Analyzes code for errors and warnings
- Checks linting rules
- **Good practice** to run before committing

---

## 🔄 When to Run Each Command

### After Cloning/First Setup:
```bash
flutter clean
flutter pub get
flutter gen-l10n
flutter pub run build_runner build --delete-conflicting-outputs
```

### After Adding New Dependencies:
```bash
flutter pub get
flutter gen-l10n  # If you added localization-related packages
```

### After Updating ARB Files (Localization):
```bash
flutter gen-l10n
```

### After Modifying Models (with json_serializable):
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### When Getting Build Errors:
```bash
flutter clean
flutter pub get
flutter gen-l10n
flutter pub run build_runner build --delete-conflicting-outputs
```

### Before Committing Code:
```bash
flutter analyze
flutter test  # If you have tests
```

---

## 🐛 Troubleshooting

### Error: "Target of URI doesn't exist: 'package:flutter_gen/gen_l10n/app_localizations.dart'"

**Solution:**
```bash
flutter gen-l10n
```

This generates the localization files in the correct location.

### Error: "Build failed" or "Code generation failed"

**Solution:**
```bash
flutter clean
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

### Error: "Package not found" or "Dependency conflict"

**Solution:**
```bash
flutter clean
flutter pub cache repair
flutter pub get
```

### Error: "Localization files not found"

**Solution:**
1. Check `l10n.yaml` exists
2. Check ARB files exist in `l10n/` directory
3. Run `flutter gen-l10n`
4. Verify files generated in `.dart_tool/flutter_gen/gen_l10n/`

---

## 📁 Generated Files Location

After running `flutter gen-l10n`, files are generated at:
```
.dart_tool/flutter_gen/gen_l10n/app_localizations.dart
.dart_tool/flutter_gen/gen_l10n/app_localizations_en.dart
.dart_tool/flutter_gen/gen_l10n/app_localizations_hi.dart
.dart_tool/flutter_gen/gen_l10n/app_localizations_gu.dart
```

These are automatically imported via:
```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

---

## ✅ Quick Setup Checklist

- [ ] Run `flutter clean`
- [ ] Run `flutter pub get`
- [ ] Run `flutter gen-l10n`
- [ ] Run `flutter pub run build_runner build --delete-conflicting-outputs`
- [ ] Run `flutter analyze`
- [ ] Verify no errors
- [ ] Run `flutter run` to test

---

## 🎯 One-Line Setup (All Commands)

```bash
cd mobile && flutter clean && flutter pub get && flutter gen-l10n && flutter pub run build_runner build --delete-conflicting-outputs && flutter analyze
```

---

## 📝 Notes

1. **Always run `flutter gen-l10n`** after modifying ARB files
2. **Run `build_runner`** after modifying models with annotations
3. **Run `flutter clean`** if you're experiencing strange build issues
4. **Check `pubspec.yaml`** has `generate: true` under `flutter:` section
5. **Verify `l10n.yaml`** exists and points to correct ARB directory

---

## 🚀 After Setup

Once setup is complete, you can:
- Run the app: `flutter run`
- Run tests: `flutter test`
- Build APK: `flutter build apk`
- Build iOS: `flutter build ios`
