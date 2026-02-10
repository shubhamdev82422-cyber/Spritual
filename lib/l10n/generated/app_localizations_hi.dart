// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'आध्यात्मिक मंत्र';

  @override
  String get welcome => 'स्वागत है';

  @override
  String get login => 'लॉगिन';

  @override
  String get register => 'रजिस्टर करें';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get name => 'नाम';

  @override
  String get forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get home => 'होम';

  @override
  String get mantras => 'मंत्र';

  @override
  String get sadhna => 'साधना';

  @override
  String get progress => 'प्रगति';

  @override
  String get profile => 'प्रोफ़ाइल';

  @override
  String get selectProblem => 'अपनी जीवन की समस्या चुनें';

  @override
  String get financialStress => 'वित्तीय तनाव';

  @override
  String get careerConfusion => 'करियर की उलझन';

  @override
  String get relationshipIssues => 'रिश्तों की समस्याएं';

  @override
  String get healthAnxiety => 'स्वास्थ्य और चिंता';

  @override
  String get innerPeace => 'आंतरिक शांति / फोकस';

  @override
  String get startSadhna => 'साधना शुरू करें';

  @override
  String dayProgress(int day, int total) {
    return '$total में से दिन $day';
  }

  @override
  String get premium => 'प्रीमियम';

  @override
  String get free => 'मुफ्त';

  @override
  String get selectLanguage => 'भाषा चुनें';

  @override
  String get chooseLanguageSubtitle => 'अपनी ऐप की भाषा चुनें';

  @override
  String get language => 'भाषा';

  @override
  String get account => 'खाता';

  @override
  String get logout => 'लॉगआउट';

  @override
  String languageChangedTo(String name) {
    return 'भाषा $name में बदल दी गई';
  }

  @override
  String get homeGreeting => 'जय श्री राम';

  @override
  String homeWelcomeUser(String greeting, String name) {
    return '$greeting, $name';
  }

  @override
  String get mainSlogan => 'मंत्र में हर जीवन समस्या का समाधान है';

  @override
  String get searchMantrasPlaceholder => 'मंत्र या देवता खोजें';

  @override
  String get reciteNow => 'अभी जप करें';

  @override
  String get mantrasByDeities => 'देवताओं के अनुसार मंत्र';

  @override
  String get howMantraHelpsTitle => 'मंत्र कैसे मदद करता है?';

  @override
  String get howMantraHelpsBody =>
      'हर मंत्र एक विशेष ऊर्जा को सक्रिय करता है जो आपके मन और शरीर को शांति और संतुलन देता है। नियमित जप जीवन में सकारात्मकता और मानसिक स्पष्टता लाता है।';

  @override
  String get craftedInBharat => 'भारत में ❤️ के साथ बनाया गया';

  @override
  String get explore => 'खोजें';

  @override
  String get settings => 'सेटिंग्स';

  @override
  String get deityShiva => 'शिव';

  @override
  String get deityBrahma => 'ब्रह्मा';

  @override
  String get deityLakshmi => 'लक्ष्मी';

  @override
  String get deityGanesh => 'गणेश';

  @override
  String get deityHanuman => 'हनुमान';

  @override
  String get deitySaraswati => 'सरस्वती';

  @override
  String get editProfile => 'प्रोफ़ाइल संपादित करें';

  @override
  String get save => 'सहेजें';

  @override
  String get phone => 'फ़ोन';

  @override
  String get profileUpdated => 'प्रोफ़ाइल सफलतापूर्वक अपडेट हो गई';

  @override
  String get birthDate => 'जन्म तिथि';

  @override
  String get birthTime => 'जन्म समय';

  @override
  String get gender => 'लिंग';

  @override
  String get selectBirthDate => 'जन्म तिथि चुनें';

  @override
  String get selectBirthTime => 'जन्म समय चुनें';

  @override
  String get selectGender => 'लिंग चुनें';

  @override
  String get male => 'पुरुष';

  @override
  String get female => 'महिला';

  @override
  String get other => 'अन्य';

  @override
  String get changePhoto => 'Change Photo';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get uploadingPhoto => 'Uploading photo…';

  @override
  String get photoUpdated => 'Photo updated';

  @override
  String get uploadFailed => 'Upload failed. Try again.';
}
