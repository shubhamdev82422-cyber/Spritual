/// Route Constants for Navigation
class RouteConstants {
  RouteConstants._();

  // Auth Routes
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgotPassword = '/forgot-password';

  // Main Routes
  static const String home = '/home';
  static const String mantras = '/mantras';
  static const String mantraDetail = '/mantras/:id';
  static const String mantraBrowse = '/mantras/browse';

  // Problem Flow Routes
  static const String problemSelection = '/problems';
  static const String reflectionQuestions = '/problems/:id/questions';
  static const String spiritualPath = '/spiritual-path';

  // Sadhna Routes
  static const String sadhnaList = '/sadhna';
  static const String sadhnaDetail = '/sadhna/:id';
  static const String startSadhna = '/sadhna/start';

  // Chanting Routes
  static const String chanting = '/chanting';

  // Progress Routes
  static const String progress = '/progress';
  static const String monthlyReport = '/progress/monthly';

  // Subscription Routes
  static const String subscription = '/subscription';
  static const String premiumFeatures = '/premium-features';

  // Profile Routes
  static const String profile = '/profile';
  static const String settings = '/settings';
  static const String reminders = '/reminders';

  // Language
  static const String languageSelection = '/language';
}
