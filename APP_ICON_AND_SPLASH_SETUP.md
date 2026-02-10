# App Icon, Label & Native Splash Setup

## What’s already done

- **App label:** Set to **"Spiritual Mantra"** on Android and iOS.
- **Native splash removed:**  
  - **Android:** Launch screen is a plain white background (no image).  
  - **iOS:** LaunchScreen has no image; plain white background.
- **App icon config:** `pubspec.yaml` is configured to use `assets/icons/app_logo.png` for both platforms.

## What you need to run

Generate the app icons from your logo (required once, and whenever you change the logo):

```bash
cd mobile
flutter pub get
dart run flutter_launcher_icons
```

This will:

- Replace all **Android** launcher icons in `android/app/src/main/res/mipmap-*/`.
- Replace all **iOS** app icons in `ios/Runner/Assets.xcassets/AppIcon.appiconset/`.

**Logo requirements:** Use a square image (e.g. 1024×1024 px) for best results. The tool will create all required sizes.

## Native changes summary

### Android

| Item | Location | Value |
|------|----------|--------|
| App name (label) | `app/src/main/res/values/strings.xml` | `app_name` = "Spiritual Mantra" |
| App name usage | `app/src/main/AndroidManifest.xml` | `android:label="@string/app_name"` |
| App icon | Set by `flutter_launcher_icons` | Uses `assets/icons/app_logo.png` |
| Launch (splash) | `res/drawable/launch_background.xml` | Plain white (no image) |

### iOS

| Item | Location | Value |
|------|----------|--------|
| Display name | `Runner/Info.plist` | `CFBundleDisplayName` = "Spiritual Mantra" |
| Bundle name | `Runner/Info.plist` | `CFBundleName` = "Spiritual Mantra" |
| App icon | Set by `flutter_launcher_icons` | Uses `assets/icons/app_logo.png` |
| Launch (splash) | `Runner/Base.lproj/LaunchScreen.storyboard` | Plain white, no image |

## Optional: adaptive icon (Android 8+)

To use a separate background color for the Android adaptive icon, add to `pubspec.yaml` under `flutter_launcher_icons`:

```yaml
flutter_launcher_icons:
  android: true
  ios: true
  image_path: "assets/icons/app_logo.png"
  adaptive_icon_background: "#E8B923"   # e.g. saffron/gold
  adaptive_icon_foreground: "assets/icons/app_logo.png"
```

Then run `dart run flutter_launcher_icons` again.
