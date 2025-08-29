import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['ar', 'en'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? arText = '',
    String? enText = '',
  }) =>
      [arText, enText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Login
  {
    'bixi8vgu': {
      'ar': 'Elsewedy HR',
      'en': 'Elsewedy HR',
    },
    'yie4jqyp': {
      'ar': 'مدير طلبات الموظفين',
      'en': 'Employee Requests Manager',
    },
    'anjl8175': {
      'ar':
          'تواصل مع مسؤول الHR للحصول على معلومات  تسجيل الدخول للتطبيق للقيام بعمليات ارسال الطلبات الى المدير',
      'en':
          'Contact your HR manager to get the app login information to send requests to your manager.',
    },
    'zym19whp': {
      'ar': 'كود الموظف',
      'en': 'Employee Code',
    },
    'xm9v25oq': {
      'ar': 'كلمة المرور',
      'en': 'password',
    },
    '5dg28wk6': {
      'ar': 'تسجيل الدخول',
      'en': 'Log in',
    },
    'zb2ce6p7': {
      'ar': 'برجاء التحقق من الاتصال بالشبكة، ثم إعادة المحاولة',
      'en': 'Please check your network connection and try again.',
    },
    'w45rv5yv': {
      'ar': 'نعم',
      'en': 'Yes',
    },
    'bo824oqk': {
      'ar': 'نعم',
      'en': 'Yes',
    },
    '8fwz69eg': {
      'ar': 'كود الموظف مطلوب',
      'en': 'EmployeeCode Is required',
    },
    '6i1ranyw': {
      'ar': 'Please choose an option from the dropdown',
      'en': '',
    },
    'fooz2fkw': {
      'ar': 'كلمة المرور مطلوبة',
      'en': 'Password required',
    },
    'prth9qfk': {
      'ar': 'Please choose an option from the dropdown',
      'en': '',
    },
    '8mdapvu0': {
      'ar': 'Home',
      'en': '',
    },
    'login_not_success': {
      'ar': "",
      'en': "",
    },
    'login_success': {
      'ar': "",
      'en': "",
    }
  },
  // UpdatePassword
  {
    '6tmket1l': {'ar': 'نعم', 'en': 'yes'},
    'pass_updated': {
      'ar': 'تم تحديث كلمة المرور، برجاء إعادة تسجيل الدخول',
      'en': 'Password updated Successfully, please login again'
    },
    'pass_not_updated': {
      'ar': 'لم يتم تحديث كملة المرور',
      'en': 'Can\'t Update Password'
    },
    'qriqqojk': {
      'ar': 'كلمة المرور القديمة',
      'en': 'password',
    },
    '6evqsi6p': {
      'ar': ' كلمة المرور الجديدة',
      'en': 'password',
    },
    'ab5co6l2': {
      'ar': 'تاكيد كلمة المرور',
      'en': 'password',
    },
    '8bhvt3ek': {
      'ar': 'تحديث كلمة المرور',
      'en': 'Update',
    },
    'lovyq5ji': {
      'ar': 'برجاء التحقق من الاتصال بالشبكة، ثم إعادة المحاولة',
      'en': 'Please check your network connection and try again.',
    },
    'z3mun7oi': {
      'ar': 'نعم',
      'en': 'Yes',
    },
    'qvow8rhg': {
      'ar': 'كلمة المرور مطلوبة',
      'en': 'Password required',
    },
    '8kxxme5o': {
      'ar': 'Please choose an option from the dropdown',
      'en': '',
    },
    '1uko0py4': {
      'ar': ' كلمة المرور الجديدة مطلوب',
      'en': '',
    },
    '1zmkexyl': {
      'ar': 'Please choose an option from the dropdown',
      'en': '',
    },
    '77zgd4s5': {
      'ar': 'تاكيد كلمة المرور مطلوب',
      'en': '',
    },
    '7m8afud7': {
      'ar': 'Please choose an option from the dropdown',
      'en': '',
    },
    'oztsc8r5': {
      'ar': 'تحديث كلمة المرور',
      'en': 'Update password',
    },
    '780x5dcc': {
      'ar': 'Home',
      'en': '',
    },
  },
  // Profile
  {
    'jwhmvryj': {'ar': 'الملف الشخصي', 'en': 'Profile'},
    '3cerpi9g': {'ar': 'إعدادات الحساب', 'en': 'Account Settings'},
    'z9adcsb7': {'ar': 'تغير كلمة المرور', 'en': 'Update Password'},
    'avk5wd6z': {
      'ar': 'لم يتم التحقق من حسابك!',
      'en': 'Your Accound don\'t verified'
    },
    'c6n4h8y9': {'ar': 'تسجيل الخروج', 'en': 'Log Out'},
    '8dflcogq': {'ar': 'اعدادات التطبيق', 'en': 'App Settings'},
    'hb69767h': {'ar': 'الانجليزية', 'en': 'English'},
    '21j7u569': {'ar': 'العربية', 'en': 'Arabic'},
    '49itwepx': {'ar': 'تحديد اللغة..', 'en': 'Select langusage'},
  },

  // SignUpPage
  {
    'eyzz4ks0': {
      'en': 'RentroCar',
      'ar': 'رينتروكار',
    },
    '9kmbdzbd': {
      'en': 'Sign Up',
      'ar': 'اشتراك',
    },
    'pogghqx8': {
      'en': 'Name',
      'ar': 'اسم',
    },
    's92zr65r': {
      'en': 'Phone number',
      'ar': 'رقم التليفون',
    },
    'cdb91vl1': {
      'en': 'Email',
      'ar': 'بريد إلكتروني',
    },
    'jsxxzxi8': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    'wala0gt1': {
      'en': 'Confirm Password',
      'ar': 'تأكيد كلمة المرور',
    },
    'l8s98555': {
      'en': 'Name is required',
      'ar': '',
    },
    'cdn48i7c': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    '7nsz4ok9': {
      'en': 'Phone number is required',
      'ar': '',
    },
    'rlw3dv04': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'الرجاء اختيار خيار من القائمة المنسدلة',
    },
    'smgx8zm6': {
      'en': 'Email is required',
      'ar': '',
    },
    '5x1jwu3i': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    '9orgji0m': {
      'en': 'Password is required',
      'ar': '',
    },
    'pu5okobd': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    'g1224dsf': {
      'en': 'Confirm Password is required',
      'ar': '',
    },
    'p6rofj79': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    'xv9ifmj5': {
      'en': 'Already have account?',
      'ar': 'هل لديك حساب بالفعل؟',
    },
    'k8wl01c9': {
      'en': 'Login',
      'ar': 'تسجيل الدخول',
    },
    'xkgkoyx1': {
      'en': 'Sign Up',
      'ar': 'اشتراك',
    },
    'dvcl7t4b': {
      'en': 'Home',
      'ar': 'بيت',
    },
  },
].reduce((a, b) => a..addAll(b));
