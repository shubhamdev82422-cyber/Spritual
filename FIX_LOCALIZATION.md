# Fix Localization Import Error

## 🔍 Problem

You're getting this error:
```
Target of URI doesn't exist: 'package:flutter_gen/gen_l10n/app_localizations.dart'
```

## 🎯 Root Cause

The localization files haven't been generated yet, OR they're in the wrong location.

## ✅ Solution Steps

### Step 1: Remove Incorrectly Generated Files (if any)

If you see `.dart` files in the `l10n/` folder, remove them:

```bash
cd mobile
rm -f l10n/*.dart
```

**Note:** Only ARB files (`.arb`) should be in `l10n/`, not Dart files.

### Step 2: Run Complete Setup

```bash
cd mobile

# Clean everything
flutter clean

# Get dependencies
flutter pub get

# Generate localization files (THIS IS THE KEY COMMAND!)
flutter gen-l10n

# Generate code (if using json_serializable, hive_generator, etc.)
flutter pub run build_runner build --delete-conflicting-outputs
```

### Step 3: Verify Files Were Generated

Check that these files exist:
```bash
ls -la .dart_tool/flutter_gen/gen_l10n/
```

You should see:
- `app_localizations.dart`
- `app_localizations_en.dart`
- `app_localizations_hi.dart`
- `app_localizations_gu.dart`

## 📋 Complete Command Sequence

```bash
cd mobile && \
flutter clean && \
flutter pub get && \
flutter gen-l10n && \
flutter pub run build_runner build --delete-conflicting-outputs && \
flutter analyze
```

## 🚀 Or Use the Setup Script

```bash
cd mobile
chmod +x setup.sh
./setup.sh
```

## ✅ After Running Commands

1. The import error should be gone
2. Your IDE should recognize `AppLocalizations`
3. You can use localization like:
   ```dart
   final l10n = AppLocalizations.of(context)!;
   Text(l10n.welcome);
   ```

## 🔄 If Still Not Working

1. **Restart your IDE** (VS Code, Android Studio, etc.)
2. **Run:** `flutter pub cache repair`
3. **Check:** `pubspec.yaml` has `generate: true` under `flutter:`
4. **Verify:** `l10n.yaml` exists and is correct
5. **Check:** ARB files exist in `l10n/` directory

## 📝 File Structure Should Be

```
mobile/
├── l10n/
│   ├── app_en.arb      ✅ (Source file)
│   ├── app_hi.arb      ✅ (Source file)
│   ├── app_gu.arb      ✅ (Source file)
│   └── *.dart          ❌ (Should NOT be here)
├── .dart_tool/
│   └── flutter_gen/
│       └── gen_l10n/
│           ├── app_localizations.dart      ✅ (Generated)
│           ├── app_localizations_en.dart   ✅ (Generated)
│           ├── app_localizations_hi.dart   ✅ (Generated)
│           └── app_localizations_gu.dart   ✅ (Generated)
└── pubspec.yaml
```

---

**Run the commands above and your localization will work!** 🎉
