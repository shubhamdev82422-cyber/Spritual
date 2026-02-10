/// Central place for all app asset paths.
/// Use these constants instead of hardcoding paths.
class AppAssets {
  AppAssets._();

  // ─────────────────────────────────────────────────────────────────────────
  // Base directories (add _icons, _animations, _audio when needed)
  // ─────────────────────────────────────────────────────────────────────────

  static const String _images = 'assets/images';

  // ─────────────────────────────────────────────────────────────────────────
  // God / deity images (Mantras By Deities section)
  // ─────────────────────────────────────────────────────────────────────────

  static const String _gods = '$_images/gods';

  static const String godShiva = '$_gods/shivji.png';
  static const String godBrahma = '$_gods/brahmaji.png';
  static const String godLakshmi = '$_gods/laxmiji.png';
  static const String godGanesh = '$_gods/ganeshji.png';
  static const String godHanuman = '$_gods/hanumanji.png';
  static const String godSaraswati = '$_gods/sarswatiji.png';
  static const String godRam = '$_gods/ramji.png';

  /// Ordered list of god image paths for the home screen deity chips.
  /// Order: Shiva, Brahma, Lakshmi, Ganesh, Hanuman, Saraswati.
  static const List<String> godImagesForHome = [
    godShiva,
    godBrahma,
    godLakshmi,
    godGanesh,
    godHanuman,
    godSaraswati,
    godRam
  ];

  // ─────────────────────────────────────────────────────────────────────────
  // Other images (add as needed)
  // ─────────────────────────────────────────────────────────────────────────

  // static const String someImage = '$_images/some_image.png';

  // ─────────────────────────────────────────────────────────────────────────
  // Icons
  // ─────────────────────────────────────────────────────────────────────────

  // static const String iconSomething = '$_icons/something.svg';

  // ─────────────────────────────────────────────────────────────────────────
  // Animations (Lottie, etc.)
  // ─────────────────────────────────────────────────────────────────────────

  // static const String animSplash = '$_animations/splash.json';

  // ─────────────────────────────────────────────────────────────────────────
  // Audio
  // ─────────────────────────────────────────────────────────────────────────

  // static const String audioMantra = '$_audio/mantra.mp3';
}
