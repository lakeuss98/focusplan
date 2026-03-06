import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/foundation.dart';

class Env {
  static String get baseUrl => dotenv.get('APP_BASE_URL');
  static bool get isDebug => kDebugMode;
  static String get apiKey => dotenv.get('API_KEY');
}
