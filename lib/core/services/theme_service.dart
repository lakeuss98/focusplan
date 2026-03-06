import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _key = "is_dark_mode";

  // Sauvegarder le choix
  Future<void> saveTheme(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, isDark);
  }

  // Charger le choix (défaut: false pour light)
  Future<bool> loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_key) ?? false;
  }
}
