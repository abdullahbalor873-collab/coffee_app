// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localization.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get chooseLanguage => 'اختر اللغة';

  @override
  String get session => 'الجلسة';

  @override
  String get loginTitle => 'تسجيل الدخول';

  @override
  String get userName => 'اسم المستخدم';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get password => 'كلمة المرور';

  @override
  String get loginButton => 'تسجيل الدخول';

  @override
  String get createAccountButton => 'إنشاء حساب';

  @override
  String get enterNameError => 'أدخل اسم المستخدم';

  @override
  String get capitalLetterError => 'يجب أن يبدأ الاسم بحرف كبير (Capital)';

  @override
  String get enterPasswordError => 'أدخل كلمة المرور';

  @override
  String get passwordLengthError => 'يجب ألا تقل كلمة المرور عن 8 أحرف';

  @override
  String get loginSuccessTitle => 'نجاح';

  @override
  String get loginSuccessMessage => 'تم تسجيل الدخول بنجاح';
}
