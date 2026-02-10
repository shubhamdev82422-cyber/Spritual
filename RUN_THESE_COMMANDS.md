# 🚀 Run These Commands to Fix Everything

## ⚠️ IMPORTANT: Run These Commands in Order

```bash
cd /Users/mac/Downloads/Projects/spritual/mobile

# 1. Clean Flutter project
flutter clean

# 2. Get all dependencies
flutter pub get

# 3. Generate localization files (THIS FIXES YOUR ERROR!)
flutter gen-l10n

# 4. Generate code for json_serializable, hive_generator, etc.
flutter pub run build_runner build --delete-conflicting-outputs

# 5. Analyze code
flutter analyze
```

## 🎯 One-Line Command (Copy & Paste)

```bash
cd /Users/mac/Downloads/Projects/spritual/mobile && flutter clean && flutter pub get && flutter gen-l10n && flutter pub run build_runner build --delete-conflicting-outputs && flutter analyze
```

## ✅ What Each Command Does

1. **`flutter clean`** - Removes all build artifacts and cached files
2. **`flutter pub get`** - Downloads and installs all dependencies
3. **`flutter gen-l10n`** - **CRITICAL** - Generates localization files in `.dart_tool/flutter_gen/gen_l10n/`
4. **`flutter pub run build_runner build`** - Generates code for annotations (json_serializable, etc.)
5. **`flutter analyze`** - Checks for errors and warnings

## 🔍 After Running Commands

The localization files will be generated at:
```
.dart_tool/flutter_gen/gen_l10n/app_localizations.dart
```

And your import will work:
```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

## ✅ Verification

After running the commands, check:
```bash
ls -la .dart_tool/flutter_gen/gen_l10n/
```

You should see the generated `.dart` files there.

---

## 🎉 That's It!

Run those commands and your localization error will be fixed!
