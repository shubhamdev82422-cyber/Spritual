/// Response from media upload API
class MediaUploadResult {
  final String url;
  final String secureUrl;
  final String publicId;
  final int? width;
  final int? height;

  MediaUploadResult({
    required this.url,
    required this.secureUrl,
    required this.publicId,
    this.width,
    this.height,
  });

  factory MediaUploadResult.fromJson(Map<String, dynamic> json) {
    return MediaUploadResult(
      url: json['url'] as String? ?? json['secure_url'] as String? ?? '',
      secureUrl: json['secureUrl'] as String? ?? json['secure_url'] as String? ?? json['url'] as String? ?? '',
      publicId: json['publicId'] as String? ?? json['public_id'] as String? ?? '',
      width: json['width'] as int?,
      height: json['height'] as int?,
    );
  }
}
