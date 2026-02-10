# Common Logger – Usage

## Overview

The app uses a **common logger** (`AppLogger`) and a **network log interceptor** for all API calls. Logs are formatted consistently and **sensitive data is masked** (passwords, tokens, etc.). Logging is **disabled in release** by default.

## AppLogger

- **Location:** `lib/core/logger/app_logger.dart`
- **Levels:** `debug`, `info`, `warning`, `error`, `none`
- **Network helpers:** `networkRequest`, `networkResponse`, `networkError`

### General logging

```dart
import 'package:spiritual_mantra_app/core/logger/app_logger.dart';

// Debug
AppLogger.d('Auth', 'Token refreshed');

// Info with data
AppLogger.i('API', 'Request started', data: {'url': url});

// Warning
AppLogger.w('Cache', 'Entry expired', error: e);

// Error with stack
AppLogger.e('Auth', 'Login failed', error: e, stackTrace: st, data: payload);
```

### Log level

- **Debug:** Only when `isEnabled` is true (debug build and level &lt; none).
- **Release:** Default minimum level is `none`, so nothing is logged unless you change it.

To change the minimum level (e.g. for staging):

```dart
AppLogger.setMinLevel(LogLevel.info);
```

## Network logging (Dio)

`NetworkLogInterceptor` is already added in `ApiService`. It logs:

1. **Request:** method, full URL, headers (sanitized), query params, body (sanitized).
2. **Response:** status code, response body (pretty-printed JSON).
3. **Error:** message, status code, response body, stack trace.

Sensitive keys are replaced with `***MASKED***` in logs:

- `password`, `confirmPassword`
- `accessToken`, `refreshToken`, `token`
- `authorization`, `bearer`

## Example console output

**Request:**

```
┌────────────── API REQUEST ──────────────
│ POST http://localhost:3000/api/v1/auth/register
│ Headers:
│   Content-Type: application/json
│   Authorization: ***MASKED***
│ Body:
│ {
│   "email": "user@example.com",
│   "password": "***MASKED***",
│   "name": "User"
│ }
└────────────────────────────────────────
```

**Response:**

```
┌────────────── API RESPONSE ─────────────
│ Status: 201
│ Body:
│ {
│   "success": true,
│   "message": "User registered successfully",
│   "data": { ... }
│ }
└────────────────────────────────────────
```

**Error:**

```
┌────────────── API ERROR ───────────────
│ DioException: 401
│ Status: 401
│ Body: { "success": false, "message": "Unauthorized" }
└────────────────────────────────────────
```

## Best practices

1. Use **tags** (e.g. `'Auth'`, `'API'`, `'Cache'`) so logs are easy to filter.
2. Don’t log **sensitive data** manually; use the logger’s network helpers so masking is consistent.
3. Use **appropriate levels:** `d` for verbose, `i` for flow, `w` for recoverable issues, `e` for failures.
4. In **release**, keep the default (no logs) unless you have a separate logging/crash reporting pipeline.

## Files

| File | Purpose |
|------|--------|
| `core/logger/app_logger.dart` | Central logger, levels, pretty JSON, sanitization |
| `core/logger/network_log_interceptor.dart` | Dio interceptor for request/response/error |
| `core/logger/logger.dart` | Barrel export |
