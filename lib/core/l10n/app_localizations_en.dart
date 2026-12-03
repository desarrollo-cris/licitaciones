// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Bids CRM';

  @override
  String get dashboardTitle => 'Main Dashboard';

  @override
  String get loginButton => 'Sign In with Google';

  @override
  String get logoutButton => 'Sign Out';

  @override
  String get loading => 'Loading...';
}
