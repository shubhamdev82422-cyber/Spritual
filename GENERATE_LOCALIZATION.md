# Fix: AppLocalizations Undefined Error

## 🐛 Error
```
Undefined name 'AppLocalizations'.
```

## ✅ Solution

Run this command to generate the localization files:

```bash
cd /Users/mac/Downloads/Projects/spritual/mobile
flutter gen-l10n
```

## 🚀 Complete Fix (All Commands)

```bash
cd /Users/mac/Downloads/Projects/spritual/mobile
flutter clean
flutter pub get
flutter gen-l10n
```

## ✅ Verification

After running `flutter gen-l10n`, verify files were created:

```bash
ls -la .dart_tool/flutter_gen/gen_l10n/
```

You should see:
- `app_localizations.dart`
- `app_localizations_en.dart`
- `app_localizations_hi.dart`
- `app_localizations_gu.dart`

## 📝 Why This Happens

The `AppLocalizations` class is **generated** by Flutter from your ARB files. It doesn't exist until you run `flutter gen-l10n`.

The import is correct:
```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
```

But the files need to be generated first!

## ✅ After Running Command

1. The error will disappear
2. `AppLocalizations` will be available
3. Your IDE will recognize it
4. Code completion will work

---

**Run `flutter gen-l10n` and the error will be fixed!** 🎉
