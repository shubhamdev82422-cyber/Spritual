/// Typed route arguments for navigation.
/// Use these when pushing routes with [AppNavigator] to keep args type-safe.
class RouteArguments {
  RouteArguments._();

  /// No arguments
  static const none = null;

  /// Generic map for routes that need custom args
  static Map<String, dynamic> map({
    required String key,
    required dynamic value,
    Map<String, dynamic>? more,
  }) {
    final m = <String, dynamic>{key: value};
    if (more != null) m.addAll(more);
    return m;
  }
}

/// Arguments for mantra detail route (e.g. /mantras/:id)
class MantraDetailArgs {
  const MantraDetailArgs({required this.mantraId});
  final String mantraId;
}

/// Arguments for sadhna detail route
class SadhnaDetailArgs {
  const SadhnaDetailArgs({required this.sadhnaId});
  final String sadhnaId;
}
