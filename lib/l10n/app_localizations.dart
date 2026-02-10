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
/// import 'l10n/app_localizations.dart';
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

  /// A list of this localizations delegate's supported locales (all 8 languages).
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('mr'),
    Locale('gu'),
    Locale('te'),
    Locale('bn'),
    Locale('ta'),
    Locale('kn'),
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

  String get selectLanguage;
  String get chooseLanguageSubtitle;
  String get language;
  String get account;
  String get logout;
  String languageChangedTo(String name);

  String get homeGreeting;
  String homeWelcomeUser(Object greeting, Object name);
  String get mainSlogan;
  String get searchMantrasPlaceholder;
  String get reciteNow;
  String get mantrasByDeities;
  String get howMantraHelpsTitle;
  String get howMantraHelpsBody;
  String get craftedInBharat;
  String get explore;
  String get settings;
  String get deityShiva;
  String get deityBrahma;
  String get deityLakshmi;
  String get deityGanesh;
  String get deityHanuman;
  String get deitySaraswati;
  String get editProfile;
  String get save;
  String get phone;
  String get profileUpdated;
  String get birthDate;
  String get birthTime;
  String get gender;
  String get selectBirthDate;
  String get selectBirthTime;
  String get selectGender;
  String get male;
  String get female;
  String get other;
  String get changePhoto;
  String get takePhoto;
  String get chooseFromGallery;
  String get uploadingPhoto;
  String get photoUpdated;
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
        'en',
        'gu',
        'hi',
        'mr',
        'bn',
        'ta',
        'te',
        'kn'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'gu':
      return AppLocalizationsGu();
    case 'mr':
      return AppLocalizationsMr();
    case 'bn':
      return AppLocalizationsBn();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'kn':
      return AppLocalizationsKn();
    default:
      return AppLocalizationsEn();
  }
}
