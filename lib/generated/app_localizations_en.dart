// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Nutrition App';

  @override
  String get welcome => 'Welcome';

  @override
  String get hello => 'Hello';

  @override
  String get theme => 'Theme';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get sex => 'Girl or Boy';

  @override
  String get age => 'Age';

  @override
  String get height => 'Height';

  @override
  String get weight => 'Weight';

  @override
  String get wh => 'W / H';

  @override
  String get appPurposeTitle => 'Helping you understand your child better';

  @override
  String get appPurposeSubtitle =>
      'Track growth, nutrition, and health with care';
}
