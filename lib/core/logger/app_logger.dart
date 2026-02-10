import 'dart:convert';

import 'package:flutter/foundation.dart';

/// Log level for filtering output.
enum LogLevel {
  debug(0),
  info(1),
  warning(2),
  error(3),
  none(4);

  const LogLevel(this.value);
  final int value;
}

/// Central application logger with network-aware formatting.
///
/// Usage:
/// ```dart
/// AppLogger.d('Tag', 'Debug message');
/// AppLogger.i('API', 'Request started', data: {'url': url});
/// AppLogger.networkRequest(method, url, headers: headers, body: body);
/// AppLogger.networkResponse(statusCode, body);
/// AppLogger.networkError(error, stackTrace);
/// ```
class AppLogger {
  AppLogger._();

  static LogLevel _minLevel = kReleaseMode ? LogLevel.none : LogLevel.debug;

  /// Set minimum level. In release, consider [LogLevel.none].
  static void setMinLevel(LogLevel level) {
    _minLevel = level;
  }

  /// Whether logging is enabled (respects level and kReleaseMode).
  static bool get isEnabled =>
      !kReleaseMode && _minLevel.value < LogLevel.none.value;

  static bool _shouldLog(LogLevel level) =>
      isEnabled && level.value >= _minLevel.value;

  static String _levelPrefix(LogLevel level) {
    switch (level) {
      case LogLevel.debug:
        return '🔍 DEBUG';
      case LogLevel.info:
        return 'ℹ️ INFO';
      case LogLevel.warning:
        return '⚠️ WARN';
      case LogLevel.error:
        return '❌ ERROR';
      case LogLevel.none:
        return '';
    }
  }

  /// Pretty-print JSON; returns original string if not valid JSON.
  static String _prettyJson(dynamic data) {
    if (data == null) return 'null';
    if (data is String) {
      try {
        final decoded = jsonDecode(data);
        const encoder = JsonEncoder.withIndent('  ');
        return encoder.convert(decoded);
      } catch (_) {
        return data;
      }
    }
    if (data is Map || data is List) {
      try {
        const encoder = JsonEncoder.withIndent('  ');
        return encoder.convert(data);
      } catch (_) {
        return data.toString();
      }
    }
    return data.toString();
  }

  /// Mask sensitive keys (password, token, etc.) in a map for logging.
  static Map<String, dynamic> _sanitize(Map<String, dynamic>? map) {
    if (map == null) return {};
    const sensitiveKeys = [
      'password',
      'confirmPassword',
      'accessToken',
      'refreshToken',
      'token',
      'authorization',
      'bearer',
    ];
    final sanitized = <String, dynamic>{};
    for (final entry in map.entries) {
      final key = entry.key.toString().toLowerCase();
      final isSensitive = sensitiveKeys.any((s) => key.contains(s));
      sanitized[entry.key] = isSensitive ? '***MASKED***' : entry.value;
    }
    return sanitized;
  }

  static void _write(LogLevel level, String tag, String message,
      {Object? error, StackTrace? stackTrace, dynamic data}) {
    if (!_shouldLog(level)) return;

    final buffer = StringBuffer();
    buffer.writeln('${_levelPrefix(level)} [$tag] $message');
    if (data != null) {
      if (data is Map) {
        buffer.writeln(_prettyJson(_sanitize(Map<String, dynamic>.from(data))));
      } else {
        buffer.writeln(_prettyJson(data));
      }
    }
    if (error != null) buffer.writeln('Error: $error');
    if (stackTrace != null) buffer.writeln(stackTrace);

    // ignore: avoid_print
    debugPrint(buffer.toString());
  }

  /// Debug.
  static void d(String tag, String message, {dynamic data}) {
    _write(LogLevel.debug, tag, message, data: data);
  }

  /// Info.
  static void i(String tag, String message, {dynamic data}) {
    _write(LogLevel.info, tag, message, data: data);
  }

  /// Warning.
  static void w(String tag, String message, {dynamic data, Object? error}) {
    _write(LogLevel.warning, tag, message, data: data, error: error);
  }

  /// Error.
  static void e(String tag, String message,
      {Object? error, StackTrace? stackTrace, dynamic data}) {
    _write(LogLevel.error, tag, message,
        error: error, stackTrace: stackTrace, data: data);
  }

  // ==================== Network logging ====================

  /// Log outgoing API request (method, url, headers, query, body).
  static void networkRequest(
    String method,
    String url, {
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
    dynamic data,
  }) {
    if (!_shouldLog(LogLevel.debug)) return;

    final buffer = StringBuffer();
    buffer.writeln('┌────────────── API REQUEST ──────────────');
    buffer.writeln('│ $method $url');
    if (headers != null && headers.isNotEmpty) {
      buffer.writeln('│ Headers:');
      for (final e in _sanitize(Map<String, dynamic>.from(headers)).entries) {
        buffer.writeln('│   ${e.key}: ${e.value}');
      }
    }
    if (queryParameters != null && queryParameters.isNotEmpty) {
      buffer.writeln('│ Query: ${_prettyJson(queryParameters)}');
    }
    if (data != null) {
      buffer.writeln('│ Body:');
      final bodyStr = data is Map
          ? _prettyJson(_sanitize(Map<String, dynamic>.from(data)))
          : _prettyJson(data);
      for (final line in bodyStr.split('\n')) {
        buffer.writeln('│ $line');
      }
    }
    buffer.writeln('└────────────────────────────────────────');

    // ignore: avoid_print
    debugPrint(buffer.toString());
  }

  /// Log API response (status, headers, body).
  static void networkResponse(int? statusCode, dynamic body,
      {Map<String, dynamic>? headers}) {
    if (!_shouldLog(LogLevel.debug)) return;

    final buffer = StringBuffer();
    buffer.writeln('┌────────────── API RESPONSE ─────────────');
    buffer.writeln('│ Status: $statusCode');
    if (headers != null && headers.isNotEmpty) {
      buffer.writeln(
          '│ Headers: ${_sanitize(Map<String, dynamic>.from(headers))}');
    }
    buffer.writeln('│ Body:');
    final bodyStr = _prettyJson(body);
    for (final line in bodyStr.split('\n')) {
      buffer.writeln('│ $line');
    }
    buffer.writeln('└────────────────────────────────────────');

    // ignore: avoid_print
    debugPrint(buffer.toString());
  }

  /// Log API error (type, message, status, body, stackTrace).
  static void networkError(
    String message, {
    int? statusCode,
    dynamic responseBody,
    dynamic error,
    StackTrace? stackTrace,
  }) {
    if (!_shouldLog(LogLevel.error)) return;

    final buffer = StringBuffer();
    buffer.writeln('┌────────────── API ERROR ───────────────');
    buffer.writeln('│ $message');
    if (statusCode != null) buffer.writeln('│ Status: $statusCode');
    if (responseBody != null)
      buffer.writeln('│ Body: ${_prettyJson(responseBody)}');
    if (error != null) buffer.writeln('│ Error: $error');
    if (stackTrace != null) buffer.writeln('│ $stackTrace');
    buffer.writeln('└────────────────────────────────────────');

    // ignore: avoid_print
    debugPrint(buffer.toString());
  }
}
