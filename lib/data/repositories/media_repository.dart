import 'dart:io';

import '../../core/errors/api_error.dart';
import '../../core/services/api_service.dart';
import '../models/api_response.dart';
import '../models/media_models.dart';

/// Repository for media upload. Use for profile avatar, content images, etc.
class MediaRepository {
  final ApiService _apiService;

  MediaRepository(this._apiService);

  /// Upload an image file. [folder] determines Cloudinary folder (e.g. 'profile', 'media').
  /// Returns the uploaded URL (use secureUrl for display/storage).
  Future<String> uploadImage(File file, {String folder = 'media'}) async {
    try {
      final response = await _apiService.uploadImage(file, folder: folder);
      if (response.isSuccess && response.data != null) {
        return response.data!.secureUrl;
      }
      throw ApiError(
        message: response.message,
        code: response.error?.code,
      );
    } catch (e) {
      if (e is ApiError) rethrow;
      throw ApiError.fromDioError(e);
    }
  }
}
