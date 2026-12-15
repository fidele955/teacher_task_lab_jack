import 'package:flutter/foundation.dart';

class ApiConfig {
  static const _configuredUrl = String.fromEnvironment('API_BASE_URL');

  static String get baseUrl {
    if (_configuredUrl.isNotEmpty) return _configuredUrl;
    if (kIsWeb) return 'http://localhost/collegio_santo_amz/collegio_samz/backend/api';
    if (defaultTargetPlatform == TargetPlatform.android) {
      return 'http://10.0.2.2/collegio_santo_amz/collegio_samz/backend/api';
    }
    return 'http://localhost/collegio_santo_amz/collegio_samz/backend/api';
  }
}
