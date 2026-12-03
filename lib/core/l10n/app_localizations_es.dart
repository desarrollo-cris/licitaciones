// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Licitaciones CRM';

  @override
  String get dashboardTitle => 'Tablero Principal';

  @override
  String get loginButton => 'Iniciar Sesión con Google';

  @override
  String get logoutButton => 'Cerrar Sesión';

  @override
  String get loading => 'Cargando...';
}
