/// Supported app languages for the language selection screen.
class AppLanguage {
  const AppLanguage({
    required this.localeCode,
    required this.displayName,
    required this.scriptCharacter,
  });

  final String localeCode;
  final String displayName;

  /// Single character (or two) from the script, shown faded on the card.
  final String scriptCharacter;

  static const List<AppLanguage> supported = [
    AppLanguage(
      localeCode: 'en',
      displayName: 'English',
      scriptCharacter: 'Aa',
    ),
    AppLanguage(
      localeCode: 'hi',
      displayName: 'हिन्दी (Hindi)',
      scriptCharacter: 'अ',
    ),
    AppLanguage(
      localeCode: 'mr',
      displayName: 'मराठी (Marathi)',
      scriptCharacter: 'म',
    ),
    AppLanguage(
      localeCode: 'gu',
      displayName: 'ગુજરાતી (Gujarati)',
      scriptCharacter: 'અ',
    ),
    AppLanguage(
      localeCode: 'te',
      displayName: 'తెలుగు (Telugu)',
      scriptCharacter: 'అ',
    ),
    AppLanguage(
      localeCode: 'bn',
      displayName: 'বাংলা (Bengali)',
      scriptCharacter: 'অ',
    ),
    AppLanguage(
      localeCode: 'ta',
      displayName: 'தமிழ் (Tamil)',
      scriptCharacter: 'ஆ',
    ),
    AppLanguage(
      localeCode: 'kn',
      displayName: 'ಕನ್ನಡ (Kannada)',
      scriptCharacter: 'ಎ',
    ),
  ];
}
