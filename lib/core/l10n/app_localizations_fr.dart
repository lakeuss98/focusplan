// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Planificateur de Projet';

  @override
  String get welcomeMessage => 'Bienvenue sur FocusPlan';

  @override
  String get changeTheme => 'Changer le Thème';

  @override
  String get noInternet => 'Pas de connexion internet';

  @override
  String get internetRestored => 'Connexion rétablie';

  @override
  String get importProject => 'Charger les projets';

  @override
  String get welcome => 'Decomposez vos projets, atteignez vos objectifs.';

  @override
  String get noConnection => 'Pas de connexion internet';

  @override
  String get connectionBack => 'Connexion rétablie';
}
