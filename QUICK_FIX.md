# Quick Fix for Localization Error

## 🐛 Error You're Seeing

```
Target of URI doesn't exist: 'package:flutter_gen/gen_l10n/app_localizations.dart'
```

## ✅ Solution (Run These Commands)

```bash
cd mobile

# Step 1: Clean everything
flutter clean

# Step 2: Get dependencies
flutter pub get

# Step 3: Generate localization files (THIS FIXES THE ERROR!)
flutter gen-l10n

# Step 4: If you're using code generation (json_serializable, etc.)
flutter pub run build_runner build --delete-conflicting-outputs
```

## 🎯 One-Line Fix

```bash
cd mobile && flutter clean && flutter pub get && flutter gen-l10n
```

## ✅ Verify It Worked

After running `flutter gen-l10n`, check that these files exist:
```
.dart_tool/flutter_gen/gen_l10n/app_localizations.dart
.dart_tool/flutter_gen/gen_l10n/app_localizations_en.dart
```

If these files exist, the import error should be gone!

## 📝 Why This Happens

The `flutter gen-l10n` command generates the localization files from your ARB files. Without running this command, the generated files don't exist, causing the import error.

## 🔄 After Fixing

Once the files are generated, your import will work:
```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

---

**Run the commands above and the error will be resolved!** 🚀
