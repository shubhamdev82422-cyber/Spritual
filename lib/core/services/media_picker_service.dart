import 'dart:io';

import 'package:image_picker/image_picker.dart';

/// Source for picking an image
enum ImagePickSource {
  camera,
  gallery,
}

/// Common service for picking images from camera or gallery.
/// Use this anywhere in the app (profile avatar, content upload, etc.).
class MediaPickerService {
  final ImagePicker _picker = ImagePicker();

  /// Pick a single image from camera.
  /// Returns the file path or null if cancelled/failed.
  Future<File?> pickImageFromCamera({
    ImageQuality imageQuality = ImageQuality.medium,
  }) async {
    final XFile? xFile = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: _qualityToInt(imageQuality),
      maxWidth: imageQuality == ImageQuality.low ? 1024 : null,
      maxHeight: imageQuality == ImageQuality.low ? 1024 : null,
    );
    if (xFile == null) return null;
    return File(xFile.path);
  }

  /// Pick a single image from gallery.
  /// Returns the file path or null if cancelled/failed.
  Future<File?> pickImageFromGallery({
    ImageQuality imageQuality = ImageQuality.medium,
  }) async {
    final XFile? xFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: _qualityToInt(imageQuality),
      maxWidth: imageQuality == ImageQuality.low ? 1024 : null,
      maxHeight: imageQuality == ImageQuality.low ? 1024 : null,
    );
    if (xFile == null) return null;
    return File(xFile.path);
  }

  /// Show source selection (camera vs gallery) is done by the UI (e.g. modal).
  /// This service only performs the actual pick. Call [pickImageFromCamera]
  /// or [pickImageFromGallery] based on user choice.
  Future<File?> pickImageFromSource(ImagePickSource source,
      {ImageQuality imageQuality = ImageQuality.medium}) async {
    switch (source) {
      case ImagePickSource.camera:
        return pickImageFromCamera(imageQuality: imageQuality);
      case ImagePickSource.gallery:
        return pickImageFromGallery(imageQuality: imageQuality);
    }
  }

  static int _qualityToInt(ImageQuality q) {
    switch (q) {
      case ImageQuality.low:
        return 50;
      case ImageQuality.medium:
        return 70;
      case ImageQuality.high:
        return 90;
      case ImageQuality.max:
        return 100;
    }
  }
}

/// Compression/quality preset for picked images
enum ImageQuality {
  low,
  medium,
  high,
  max,
}
