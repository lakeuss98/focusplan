// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Project Planner';

  @override
  String get welcomeMessage => 'Welcome to FocusPlan';

  @override
  String get changeTheme => 'Change Theme';

  @override
  String get noInternet => 'No internet connection';

  @override
  String get internetRestored => 'Connection restored';

  @override
  String get importProject => 'Import Project';

  @override
  String get welcome => 'Decomposez our  projects, grap  your objectifs.';

  @override
  String get noConnection => 'no connection internet';

  @override
  String get connectionBack => 'Connection restored';
}
