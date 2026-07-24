// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get chooseLanguage => 'Choose Language';

  @override
  String get session => 'Session';

  @override
  String get loginTitle => 'Login';

  @override
  String get userName => 'User Name';

  @override
  String get phone => 'Phone';

  @override
  String get password => 'Password';

  @override
  String get loginButton => 'Login';

  @override
  String get createAccountButton => 'Create Account';

  @override
  String get enterNameError => 'Enter your Name';

  @override
  String get capitalLetterError => 'Name must start with a capital letter';

  @override
  String get enterPasswordError => 'Enter your Password';

  @override
  String get passwordLengthError => 'Password must be at least 8 characters';

  @override
  String get loginSuccessTitle => 'Success';

  @override
  String get loginSuccessMessage => 'Logged in successfully';
}
