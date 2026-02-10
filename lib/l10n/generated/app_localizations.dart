import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_bn.dart';
import 'app_localizations_en.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('bn'),
    Locale('en'),
    Locale('gu'),
    Locale('hi'),
    Locale('kn'),
    Locale('mr'),
    Locale('ta'),
    Locale('te')
  ];

  /// The application name
  ///
  /// In en, this message translates to:
  /// **'Spiritual Mantra'**
  String get appName;

  /// Welcome message
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// Login button text
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Register button text
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// Email label
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// Password label
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// Name label
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// Forgot password link
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPassword;

  /// Home screen title
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// Mantras screen title
  ///
  /// In en, this message translates to:
  /// **'Mantras'**
  String get mantras;

  /// Sadhna screen title
  ///
  /// In en, this message translates to:
  /// **'Sadhna'**
  String get sadhna;

  /// Progress screen title
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progress;

  /// Profile screen title
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Problem selection title
  ///
  /// In en, this message translates to:
  /// **'Select Your Life Problem'**
  String get selectProblem;

  /// Financial stress problem
  ///
  /// In en, this message translates to:
  /// **'Financial Stress'**
  String get financialStress;

  /// Career confusion problem
  ///
  /// In en, this message translates to:
  /// **'Career Confusion'**
  String get careerConfusion;

  /// Relationship issues problem
  ///
  /// In en, this message translates to:
  /// **'Relationship Issues'**
  String get relationshipIssues;

  /// Health and anxiety problem
  ///
  /// In en, this message translates to:
  /// **'Health & Anxiety'**
  String get healthAnxiety;

  /// Inner peace problem
  ///
  /// In en, this message translates to:
  /// **'Inner Peace / Focus'**
  String get innerPeace;

  /// Start sadhna button
  ///
  /// In en, this message translates to:
  /// **'Start Sadhna'**
  String get startSadhna;

  /// Day progress text
  ///
  /// In en, this message translates to:
  /// **'Day {day} of {total}'**
  String dayProgress(int day, int total);

  /// Premium label
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premium;

  /// Free label
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// Language selection screen title
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// Language selection subtitle
  ///
  /// In en, this message translates to:
  /// **'Choose your app\'s language'**
  String get chooseLanguageSubtitle;

  /// Language settings label
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// Account section label
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// Logout button
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// Snackbar when language is changed
  ///
  /// In en, this message translates to:
  /// **'Language changed to {name}'**
  String languageChangedTo(String name);

  /// No description provided for @homeGreeting.
  ///
  /// In en, this message translates to:
  /// **'Jai Shree Ram'**
  String get homeGreeting;

  /// Home header: Hindu greeting and user name
  ///
  /// In en, this message translates to:
  /// **'{greeting}, {name}'**
  String homeWelcomeUser(String greeting, String name);

  /// No description provided for @mainSlogan.
  ///
  /// In en, this message translates to:
  /// **'Mantra has solutions for every life problem'**
  String get mainSlogan;

  /// No description provided for @searchMantrasPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search Mantras or Deities'**
  String get searchMantrasPlaceholder;

  /// No description provided for @reciteNow.
  ///
  /// In en, this message translates to:
  /// **'Recite Now'**
  String get reciteNow;

  /// No description provided for @mantrasByDeities.
  ///
  /// In en, this message translates to:
  /// **'Mantras By Deities'**
  String get mantrasByDeities;

  /// No description provided for @howMantraHelpsTitle.
  ///
  /// In en, this message translates to:
  /// **'How does Mantra help?'**
  String get howMantraHelpsTitle;

  /// No description provided for @howMantraHelpsBody.
  ///
  /// In en, this message translates to:
  /// **'Every mantra activates a particular energy that provides peace and balance to your mind and body. Regular chanting brings positivity and mental clarity in your life.'**
  String get howMantraHelpsBody;

  /// No description provided for @craftedInBharat.
  ///
  /// In en, this message translates to:
  /// **'Crafted with ❤️ in Bharat'**
  String get craftedInBharat;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @deityShiva.
  ///
  /// In en, this message translates to:
  /// **'Shiva'**
  String get deityShiva;

  /// No description provided for @deityBrahma.
  ///
  /// In en, this message translates to:
  /// **'Brahma'**
  String get deityBrahma;

  /// No description provided for @deityLakshmi.
  ///
  /// In en, this message translates to:
  /// **'Lakshmi'**
  String get deityLakshmi;

  /// No description provided for @deityGanesh.
  ///
  /// In en, this message translates to:
  /// **'Ganesh'**
  String get deityGanesh;

  /// No description provided for @deityHanuman.
  ///
  /// In en, this message translates to:
  /// **'Hanuman'**
  String get deityHanuman;

  /// No description provided for @deitySaraswati.
  ///
  /// In en, this message translates to:
  /// **'Saraswati'**
  String get deitySaraswati;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdated;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// No description provided for @birthTime.
  ///
  /// In en, this message translates to:
  /// **'Birth Time'**
  String get birthTime;

  /// No description provided for @gender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get gender;

  /// No description provided for @selectBirthDate.
  ///
  /// In en, this message translates to:
  /// **'Select birth date'**
  String get selectBirthDate;

  /// No description provided for @selectBirthTime.
  ///
  /// In en, this message translates to:
  /// **'Select birth time'**
  String get selectBirthTime;

  /// No description provided for @selectGender.
  ///
  /// In en, this message translates to:
  /// **'Select gender'**
  String get selectGender;

  /// No description provided for @male.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get male;

  /// No description provided for @female.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get female;

  /// No description provided for @other.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// No description provided for @changePhoto.
  ///
  /// In en, this message translates to:
  /// **'Change Photo'**
  String get changePhoto;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @uploadingPhoto.
  ///
  /// In en, this message translates to:
  /// **'Uploading photo…'**
  String get uploadingPhoto;

  /// No description provided for @photoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Photo updated'**
  String get photoUpdated;

  /// No description provided for @uploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed. Try again.'**
  String get uploadFailed;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'bn',
        'en',
        'gu',
        'hi',
        'kn',
        'mr',
        'ta',
        'te'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'bn':
      return AppLocalizationsBn();
    case 'en':
      return AppLocalizationsEn();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
    case 'mr':
      return AppLocalizationsMr();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
