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

  static List<String> languages() => ['en', 'ar'];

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
    String? enText = '',
    String? arText = '',
  }) =>
      [enText, arText][languageIndex] ?? '';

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
  // Start
  {
    'ogc6h2r9': {
      'en': 'WELCOME',
      'ar': 'مرحبــأ',
    },
    '4iq7slee': {
      'en': 'All services in one place',
      'ar': 'كل خدمات الشحن في مكان واحد',
    },
    'ieysq8ov': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // Login
  {
    'l0o9q6y4': {
      'en': 'اللغة العربية',
      'ar': 'اللغة العربية ',
    },
    'n8y05e7f': {
      'en': '',
      'ar': '',
    },
    'ze3m37np': {
      'en': 'Login',
      'ar': 'تسجيل الدخول',
    },
    'm5qo8hnd': {
      'en': 'Email',
      'ar': 'البريد الإلكتروني',
    },
    'mf4srvje': {
      'en': '',
      'ar': '',
    },
    'eefxbplv': {
      'en': '',
      'ar': '',
    },
    'yikxp0nv': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    '7v52ifuz': {
      'en': 'Remember me',
      'ar': 'تذكرني',
    },
    'nflzaz0l': {
      'en': 'Sign in',
      'ar': 'تسجيل الدخول',
    },
    '1d0ycpt5': {
      'en': 'Forgot the password?',
      'ar': 'نسيت كلمة المرور؟',
    },
    'vpd2uinh': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'cf6o6r5k': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار احد الخيار',
    },
    'sapcnpa8': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'qhxn38kh': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار احد الخيار',
    },
    'w1zmrs5c': {
      'en': 'Don’t have an account?',
      'ar': 'ليس لديك حساب؟',
    },
    '64p75hm8': {
      'en': '   Sign up',
      'ar': 'إنشاء حساب',
    },
    'f4f5yys3': {
      'en': 'Home',
      'ar': 'الرئيسي',
    },
  },
  // onBoard_Profile
  {
    '91bw3rji': {
      'en': 'Complete Your Profile',
      'ar': 'إكمال الملف الشخصي',
    },
    'ep295yib': {
      'en': 'الاسم على البطاقة',
      'ar': 'الاسم على البطاقة',
    },
    '0j9b3tya': {
      'en': 'Full Name',
      'ar': 'الاسم كامل',
    },
    'm9uyjv6s': {
      'en': 'User Name',
      'ar': 'اسم المستخدم',
    },
    'lbkgbmqi': {
      'en': 'phone number',
      'ar': 'رقم الهاتف',
    },
    'ydse5by4': {
      'en': 'رقم الهوية',
      'ar': 'رقم الهوية',
    },
    'tf67i3o4': {
      'en': '',
      'ar': '',
    },
    '9dyjpeqh': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'x0bohqc8': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '5jdp8dgj': {
      'en': 'UserName is required',
      'ar': 'اسم المستخدم مطلوب',
    },
    'yfgwtqdg': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار اخيار',
    },
    'b1bjuo7w': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '2qey04bw': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار اخيار',
    },
    'i9opaxj2': {
      'en': 'رقم البطاقة يجب ان يكون14 رقم',
      'ar': 'رقم البطاقة يجب ان يكون14 رقم',
    },
    '1tl2r3jm': {
      'en': 'رقم البطاقة يجب ان يكون11 رقم',
      'ar': 'رقم البطاقة يجب ان يكون14 رقم',
    },
    'qmt19tp4': {
      'en': 'رقم البطاقة يجب ان يكون14 رقم',
      'ar': 'رقم البطاقة يجب ان يكون14 رقم',
    },
    'b96aa74u': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار اخيار',
    },
    'qpeypoks': {
      'en': 'Continue',
      'ar': 'إستمرار',
    },
    'lnb8l6m1': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // ForgotPass
  {
    '77w38e6m': {
      'en': 'Forgot Password',
      'ar': 'نسيت كلمة المرور',
    },
    'ax3mwrz0': {
      'en': 'mobile',
      'ar': 'رقم الهاتف',
    },
    'lh3jyqys': {
      'en': 'New Password',
      'ar': 'كلمة المرور الجديدة',
    },
    'wsg2lbwf': {
      'en': 'Email',
      'ar': 'البريد الإلكتروني',
    },
    '8nrbmp0g': {
      'en': 'Continue',
      'ar': 'إستمرار',
    },
    '8xwi23a0': {
      'en': 'Select which contact details should we use to reset your password',
      'ar':
          'حدد تفاصيل الاتصال التي يجب أن نستخدمها لإعادة تعيين كلمة المرور الخاصة بك',
    },
    'b422yce0': {
      'en': 'Email',
      'ar': 'البريد الإلكتروني',
    },
    'rzi5akjn': {
      'en': 'Continue',
      'ar': 'إستمرار',
    },
    '42pnql6x': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // shop
  {
    'jvc5aydb': {
      'en': 'ريال يمني',
      'ar': 'ريال يمني',
    },
    'wmzwmiuq': {
      'en': 'المتجر',
      'ar': 'المتجر',
    },
    'mqvueu06': {
      'en': 'Shop',
      'ar': 'المتجر',
    },
  },
  // ProfileEdit
  {
    'tottirw2': {
      'en': 'Edit Profile',
      'ar': 'تعديل الملف الشخصي',
    },
    'jusrtbjm': {
      'en': 'Full Name',
      'ar': 'الاسم كامل',
    },
    'aekq22u1': {
      'en': 'Email',
      'ar': 'البريد الإلكتروني',
    },
    'xvj1ymw6': {
      'en': 'phone number',
      'ar': 'رقم الهاتف',
    },
    'a5mm73r4': {
      'en': '',
      'ar': '',
    },
    'etnfphcj': {
      'en': 'رقم البطاقة الشخصية',
      'ar': 'رقم البطاقة الشخصية',
    },
    'qia5637y': {
      'en': '',
      'ar': '',
    },
    'x0wogarh': {
      'en': 'Update',
      'ar': 'تحديث',
    },
    'luoj2o3j': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'cm344mut': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'w3pxefrr': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'imu046hc': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'q6q7tf4d': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    't1u4ox74': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '9imci6ne': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'fm7iixkz': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '8gdcsc2y': {
      'en': 'Home',
      'ar': 'الرئسية',
    },
  },
  // Language
  {
    '5fhgfbyz': {
      'en': 'Language',
      'ar': 'اللغة',
    },
    'ekmdo5ts': {
      'en': 'Change Language',
      'ar': 'تغيير اللغة',
    },
    'c49dobms': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // Signup
  {
    'qoeoz6qe': {
      'en': 'Signup',
      'ar': 'انشاء حساب',
    },
    's7bqyqpk': {
      'en': 'Create new account',
      'ar': 'انشاء حساب جديد',
    },
    '9bakqz1g': {
      'en': 'Email',
      'ar': 'البريد الإلكتروني',
    },
    'u9etdywn': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    'u2wxlynf': {
      'en': 'Retry Password',
      'ar': 'اعادة كلمة المرور',
    },
    '5akph81w': {
      'en': 'Signup',
      'ar': 'انشاء حساب',
    },
    'ysut8ogx': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'q9u655km': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'yha59gtw': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '17i9h1gu': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '6nugwj54': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '9e8matkp': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    't5r24t2l': {
      'en': 'Have an account?',
      'ar': 'لديك حساب',
    },
    '8jt08qlz': {
      'en': '  Login',
      'ar': 'تسجيل الدخول',
    },
    '4kthvvdn': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // APPS
  {
    '8wn62odc': {
      'en': 'Apps',
      'ar': 'البرامج',
    },
    '3jsrnh8x': {
      'en': 'Check',
      'ar': 'إستعلام',
    },
    '2xncc0f3': {
      'en': 'بحث',
      'ar': 'بحث',
    },
    'yznc9yic': {
      'en': 'Search',
      'ar': 'بحث',
    },
    'eo56i46e': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // CARD
  {
    'jh6d16x5': {
      'en': 'Cards',
      'ar': 'البطاقات',
    },
    '3ugutkpr': {
      'en': 'Check',
      'ar': 'استعلام',
    },
    '8blfzqc1': {
      'en': 'بحث',
      'ar': 'بحث',
    },
    'soaww9oa': {
      'en': 'Search',
      'ar': 'بحث',
    },
    's3tr2mze': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // daitail
  {
    '3h23yia1': {
      'en': '',
      'ar': '',
    },
    'kwarv6ui': {
      'en': '',
      'ar': '',
    },
    '8arp00kd': {
      'en': '\$',
      'ar': '\$',
    },
    'aqwh8ssf': {
      'en': '',
      'ar': '',
    },
    '4sm88zyy': {
      'en': 'YER',
      'ar': 'YER',
    },
    '0mg10bpf': {
      'en': 'ريال يمني',
      'ar': 'ريال يمني',
    },
    '3cvvagwv': {
      'en': 'Preparation Time',
      'ar': 'وقت التحضير',
    },
    '4oh9xjhf': {
      'en': 'player_id',
      'ar': 'معرف اللاعب',
    },
    '0h2iec6c': {
      'en': 'zone_id',
      'ar': 'معرف المنطقة',
    },
    'bwpy00dq': {
      'en': 'EMAIL',
      'ar': 'البريد الإلكتروني',
    },
    '5q27iibc': {
      'en': 'EMAIL',
      'ar': 'البريد الإلكتروني',
    },
    'djalsfau': {
      'en': 'server_name',
      'ar': 'اسم الخادم',
    },
    'r7vs2ced': {
      'en': 'server_name',
      'ar': 'اسم الخادم',
    },
    'k0yiwq7p': {
      'en': 'mobile',
      'ar': 'رقم الهاتف',
    },
    'vmc7p2vm': {
      'en': 'mobile',
      'ar': 'رقم الهاتف',
    },
    'l6jcpa8n': {
      'en': 'card_no',
      'ar': 'رقم البطاقة',
    },
    'k2m3a3ez': {
      'en': 'card_no',
      'ar': 'رقم البطاقة',
    },
    'rqxuq1jh': {
      'en': 'Note',
      'ar': 'ملاحظة',
    },
    '1wgw80c4': {
      'en': 'Continue',
      'ar': 'استمرار',
    },
    'eopeg69s': {
      'en': 'Continue',
      'ar': 'استمرار',
    },
    'ryi2qn8x': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'wv6glsn8': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'sjhx7arp': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'duail4r2': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '6qbpqiwc': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'e73mxglx': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'rzs7682r': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'plgativp': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '7zmefvi4': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'aod1kp72': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'z99k4htk': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'y4puy0hb': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'o6lpuveq': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'oqdikuhd': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '80tp0ye4': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'oulb0484': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'i88n0bki': {
      'en': '',
      'ar': '',
    },
    'fpzxmrf6': {
      'en': '',
      'ar': '',
    },
    'gvggbfgn': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // gamepackage
  {
    'pbf3gyze': {
      'en': 'دولار',
      'ar': 'دولار',
    },
    '2eexp49f': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // gamess
  {
    'f9aoyq9b': {
      'en': 'Games',
      'ar': 'شحن الألعاب',
    },
    '04iziarq': {
      'en': 'Check',
      'ar': 'إستعلام',
    },
    '9xo2epzh': {
      'en': 'بحث',
      'ar': 'بحث',
    },
    'c9nhnhd0': {
      'en': 'Search',
      'ar': 'البحث',
    },
    'w0up79vr': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // homepage
  {
    'xbo6j1s7': {
      'en': 'Available balance',
      'ar': 'الرصيد المتاح',
    },
    'waemhsjz': {
      'en': 'YER',
      'ar': 'YER',
    },
    'v4kjlqlw': {
      'en': 'Available balance',
      'ar': 'الرصيد',
    },
    'qnfucwu5': {
      'en': '\$',
      'ar': '\$',
    },
    'y0uoee50': {
      'en': 'إرسال',
      'ar': 'إرسال',
    },
    'y40qcpy1': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'o5mhhe79': {
      'en': 'إستلام',
      'ar': 'إستلام',
    },
    '3og8g61q': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'dzsht88y': {
      'en': 'تأكد من الانترنت',
      'ar': 'تأكد من الانترنت',
    },
    'e30lkrf9': {
      'en': ' TRANSFER',
      'ar': 'تحويل',
    },
    'g6d7l4rt': {
      'en': 'TOP UP',
      'ar': 'شحن الرصيد',
    },
    'icarh9pf': {
      'en': 'Balance',
      'ar': 'الرصيد',
    },
  },
  // sendmonyemen
  {
    '4b4es39l': {
      'en': 'بيانات المستلم',
      'ar': 'بيانات المستلم',
    },
    'hhkfr1gb': {
      'en': 'بيانات المستلم',
      'ar': 'بيانات المستلم',
    },
    'iydtxci5': {
      'en': 'Enter the phone..',
      'ar': 'رقم الهاتف',
    },
    'wj7kbrse': {
      'en': 'Enter the amount',
      'ar': 'أدخل المبلغ',
    },
    '26f556yf': {
      'en': 'اسم المستلم',
      'ar': 'اسم المستلم:',
    },
    '5xfye18z': {
      'en': 'رقم المستلم',
      'ar': 'رقم المستلم',
    },
    '1gwiclfg': {
      'en': 'ملاحظة',
      'ar': 'ملاحظة',
    },
    'dzsvgyrw': {
      'en': 'Confirm Send',
      'ar': 'تأكيد الإرسال',
    },
    'nzibifdz': {
      'en': 'Money transfer YER',
      'ar': 'تحويل الأموال بالريال اليمني',
    },
    'vljer0kb': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // TOPUPP
  {
    '9yjbt6bb': {
      'en': 'Account charging',
      'ar': 'شحن الرصيد',
    },
    'cwt295at': {
      'en': 'Make sure to fill in the data correctly.',
      'ar': 'تأكد من ملء البيانات بشكل صحيح.',
    },
    '0cj3wa8s': {
      'en': 'Bank transfer',
      'ar': 'التحويل البنكي',
    },
    'dosbrnco': {
      'en': 'Local wallets',
      'ar': 'المحافظ المحلية',
    },
    'vzoooryh': {
      'en': 'VISA - MASTER',
      'ar': 'فيزا - ماستر',
    },
    'lwekh2b8': {
      'en': 'USDT',
      'ar': 'USDT',
    },
    'e32r172e': {
      'en': 'Contact us',
      'ar': 'اتصل بنا',
    },
    '1i1qv8s1': {
      'en': '+967 783380906',
      'ar': '+967 783380906',
    },
    'hkcnxn6r': {
      'en': 'support@pay4g.net',
      'ar': 'support@pay4g.net',
    },
    'mfo6rdvu': {
      'en': 'balance charging',
      'ar': 'شحن الرصيد',
    },
    '9g81y9w6': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // MAHFAZA
  {
    '55zrv6nq': {
      'en': 'Charging wallet',
      'ar': 'شحن الرصيد',
    },
    'w2hrutf4': {
      'en': 'Charge the Account via a local wallet',
      'ar': 'شحن الحساب عبر محفظة محلية',
    },
    'bz5ngd69': {
      'en': 'Choose the wallet type, and confirm the transfer data.',
      'ar': 'اختر نوع المحفظة، ثم قم بتأكيد بيانات التحويل.',
    },
    '6d8cd2rx': {
      'en': 'Choose wallet',
      'ar': 'اختر المحفظة',
    },
    'e8rtar52': {
      'en': 'Search for an item...',
      'ar': 'Search for an item...',
    },
    'x5v6z7lv': {
      'en': 'جيب',
      'ar': 'جيب',
    },
    '6ln3uwf1': {
      'en': 'فلوسك',
      'ar': 'فلوسك',
    },
    '74dl4zpy': {
      'en': 'كاش',
      'ar': 'كاش',
    },
    'hppzr0nx': {
      'en': 'ون كاش',
      'ar': 'ون كاش',
    },
    'ebyb1u4h': {
      'en': 'جوالي',
      'ar': 'جوالي',
    },
    'tnbwvnwz': {
      'en': 'ارسل الى',
      'ar': 'ارسل الى',
    },
    'tinysawt': {
      'en': 'Name:',
      'ar': 'الاسم :',
    },
    '8ldodju6': {
      'en': 'عبدالودود عبدالله حسين  علي فقيه',
      'ar': 'عبدالودود عبدالله حسين  علي فقيه',
    },
    'nyf8jkh6': {
      'en': 'Account number:',
      'ar': 'رقم الحساب',
    },
    'n1elye75': {
      'en': '782558002',
      'ar': '782558002',
    },
    '98i2zphe': {
      'en': 'Confirm transfer',
      'ar': 'تأكيد التحويل',
    },
    'b78jntnq': {
      'en': 'Account number ',
      'ar': 'رقم الحساب المراد شحنه',
    },
    'tkkbccr9': {
      'en': 'Amount',
      'ar': 'المبلغ',
    },
    't8m7fo4l': {
      'en': 'Download notifications',
      'ar': 'تنزيل الاشعار',
    },
    'p820m6o6': {
      'en': 'SEND',
      'ar': 'إرسال',
    },
    'gqi006f9': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '3jylstnl': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار ',
    },
    'g0mv05gt': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'mzmgdp05': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار ',
    },
    '3559a556': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // TRANSMONY
  {
    'cu7iz062': {
      'en': 'Wallet recharge via bank transfer',
      'ar': 'شحن الرصيد عن طريق التحويل البنكي',
    },
    '6qniitll': {
      'en': 'حوالات مصرفية عبر النجم ، الحزمي ، الامتياز ، الاكوع عملة قديم',
      'ar': 'حوالات مصرفية عبر النجم ، الحزمي ، الامتياز ، الاكوع عملة قديم',
    },
    'wgxivfko': {
      'en': 'Choose the bank',
      'ar': 'اختر البنك',
    },
    '0zgxc67l': {
      'en': 'Search for an item...',
      'ar': 'Search for an item...',
    },
    'fmim4hfc': {
      'en': 'النجم',
      'ar': 'النجم',
    },
    '55gu99ri': {
      'en': 'الحزمي',
      'ar': 'الحزمي',
    },
    'tw0euhuh': {
      'en': 'الامتياز',
      'ar': 'الامتياز',
    },
    '5azhtlfr': {
      'en': 'الاكوع',
      'ar': 'الاكوع',
    },
    '2vwd7v3b': {
      'en': 'بيانات التحويل',
      'ar': 'بيانات التحويل',
    },
    'hck1dtwg': {
      'en': 'Name :',
      'ar': 'الرئيسية',
    },
    'e2v2ziqy': {
      'en': 'عبدالودود عبدالله حسين  علي فقيه',
      'ar': 'عبدالودود عبدالله حسين  علي فقيه',
    },
    't3eljgy7': {
      'en': 'Account number : ',
      'ar': 'رقم الحساب',
    },
    'ewn0ee5w': {
      'en': '782558002',
      'ar': '782558002',
    },
    'f19rh3lj': {
      'en': 'Confirm transfer',
      'ar': 'تأكيد التحويل',
    },
    'lv6bgpw8': {
      'en': 'account number to which you want to charge',
      'ar': ' رقم الحساب  المراد شحنه',
    },
    'mpai8ih9': {
      'en': 'Currency',
      'ar': 'العملة',
    },
    'az6t9q6y': {
      'en': 'Search...',
      'ar': 'البحث',
    },
    'kg8x9jzy': {
      'en': '\$',
      'ar': '\$',
    },
    'ir1d3o3g': {
      'en': 'YER',
      'ar': 'YER',
    },
    'e4wee3ui': {
      'en': 'Amount',
      'ar': 'المبلغ',
    },
    'nazs2oly': {
      'en': 'Download notification',
      'ar': 'تنزيل اشعار',
    },
    'eesytsft': {
      'en': 'SEND',
      'ar': 'إرسال',
    },
    '4xtoiys0': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'c38o7mpy': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    '1rkwg3d7': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    '5lj25985': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'r5isk1zp': {
      'en': 'Account charging',
      'ar': 'شحن الحساب',
    },
    '28p9jf8d': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // USDT
  {
    'tjf04ji8': {
      'en': 'Wallet charging via digital currencies',
      'ar': 'شحن المحفظة عن طريق العملات الرقمية',
    },
    'w8swydnu': {
      'en': 'Select the currency type, and confirm the conversion data.',
      'ar': 'حدد نوع العملة، ثم قم بتأكيد بيانات التحويل.',
    },
    'ws2fxn5h': {
      'en': 'USDT',
      'ar': 'USDT',
    },
    'lbcdpdc5': {
      'en': 'Search for an item...',
      'ar': 'Search for an item...',
    },
    'caq79236': {
      'en': 'TRC20',
      'ar': 'TRC20',
    },
    'slwh5ffs': {
      'en': 'Send to',
      'ar': 'إرسال الى',
    },
    'if39rnsy': {
      'en': 'Network type',
      'ar': 'نوع الشبكة',
    },
    'aoed54z8': {
      'en': 'TRC20',
      'ar': 'TRC20',
    },
    'yklm42w9': {
      'en': 'TextField',
      'ar': '',
    },
    'zjn1fj1f': {
      'en': 'THdxFC5g5bRZXTkQdXKe9PFTNUgAb7Y7mN',
      'ar': 'THdxFC5g5bRZXTkQdXKe9PFTNUgAb7Y7mN',
    },
    'bgru01gm': {
      'en': 'Confirm transfer',
      'ar': 'تأكيد التحويل',
    },
    '8pensdcl': {
      'en': 'Account number',
      'ar': 'رقم الحساب المراد شحنه',
    },
    'wh4cy4l6': {
      'en': 'Currency',
      'ar': 'العملة',
    },
    '8kktw6uj': {
      'en': 'Search...',
      'ar': 'بحث',
    },
    '7qz6z7vk': {
      'en': '\$',
      'ar': '\$',
    },
    'fbp93n0i': {
      'en': 'YER',
      'ar': 'YER',
    },
    'kuswrdbu': {
      'en': 'Amount',
      'ar': 'المبلغ',
    },
    'ouxvmrw3': {
      'en': 'Download notification',
      'ar': 'تنزيل اشعار',
    },
    'bncwjywq': {
      'en': 'SEND',
      'ar': 'إرسال',
    },
    '3u87sz9j': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'sx08rucw': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'bv7y4zg0': {
      'en': 'Amount is required',
      'ar': '',
    },
    '2pyjemvs': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'fggj0qe1': {
      'en': 'Wallet charging',
      'ar': 'شحن المحفظة',
    },
    '3xncvf8u': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // DONERASEEED
  {
    'p7dq0qdj': {
      'en': 'شكرا لإستخدامك خدماتنا',
      'ar': 'شكرا لإستخدامك خدماتنا',
    },
    '0vvhy7ub': {
      'en': 'الرقم   ',
      'ar': 'الرقم   ',
    },
    'tv5tl5v5': {
      'en': 'رقم العملية',
      'ar': 'رقم العملية',
    },
    'hnp5f7lg': {
      'en': 'السعر',
      'ar': 'السعر',
    },
    'pqqv0eci': {
      'en': 'جرب خدماتنا الآخرى',
      'ar': 'جرب خدماتنا الآخرى',
    },
    'oh12atm6': {
      'en': 'الرصيد',
      'ar': 'الرصيد',
    },
    'q6ny6syj': {
      'en': 'بطاقات',
      'ar': 'بطاقات',
    },
    'pb9pt7id': {
      'en': 'الفواتير',
      'ar': 'الفواتير',
    },
    'ujda057e': {
      'en': 'برامج',
      'ar': 'برامج',
    },
    '2mursavp': {
      'en': 'العاب',
      'ar': 'العاب',
    },
    'qfrlyrw3': {
      'en': 'HOME',
      'ar': 'الرئيسية',
    },
  },
  // pincode
  {
    'dmhd5fpj': {
      'en': 'PIN code is required',
      'ar': 'PIN code is required',
    },
    'xlh8m33z': {
      'en': 'تأكــيد',
      'ar': 'تأكــيد',
    },
    'm8duyiz5': {
      'en': 'إعادة الإرسال',
      'ar': 'إعادة الإرسال',
    },
    'i7um0zai': {
      'en': 'verify your phone no.',
      'ar': 'تأكيد رقم الهاتف',
    },
    'qbps3rzy': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // proceshahn
  {
    'he2o3jf8': {
      'en': 'اجمالي مبلغ الشحن ',
      'ar': 'اجمالي مبلغ الشحن ',
    },
    'mn42oddl': {
      'en': 'يمن موبايل',
      'ar': 'يمن موبايل',
    },
    'w7wzt5wi': {
      'en': 'يو',
      'ar': 'يو',
    },
    'hugn5jof': {
      'en': 'واي',
      'ar': 'واي',
    },
    'gcubhamd': {
      'en': 'سبأفون',
      'ar': 'سبأفون',
    },
    '82usnznn': {
      'en': 'رقم الهاتف',
      'ar': 'رقم الهاتف',
    },
    '2sig0ixw': {
      'en': 'رقم الهاتف',
      'ar': 'رقم الهاتف',
    },
    'ymti47pf': {
      'en': 'ارسال العمولة',
      'ar': 'ارسال العمولة',
    },
    'bfj0ig7v': {
      'en': 'اجمالي العموله',
      'ar': 'اجمالي العموله',
    },
    'dkkei1ld': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    'o3yq72vu': {
      'en': 'ارسال ',
      'ar': 'ارسال ',
    },
    'vhbhl847': {
      'en': 'اجمالي العموله is required',
      'ar': 'اجمالي العموله is required',
    },
    '1qs4b8rz': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'bwgm7mnv': {
      'en': 'مخطط نشاط العميل لاخر ثلاثين يوم ',
      'ar': 'مخطط نشاط العميل لاخر ثلاثين يوم ',
    },
    't3jmc69f': {
      'en': 'التفاصيل',
      'ar': 'التفاصيل',
    },
    'jm00wejy': {
      'en': 'تصفير',
      'ar': 'تحديث',
    },
    '7vstp2sn': {
      'en': 'Last 30 Days',
      'ar': 'Last 30 Days',
    },
    '6ucd1yxk': {
      'en': 'Avg. Grade',
      'ar': 'Avg. Grade',
    },
    'spwp8k1j': {
      'en': 'عمليات الشحن',
      'ar': 'عمليات الشحن',
    },
    'eqgntqas': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // senddollar
  {
    'zhvp895l': {
      'en': 'بيانات المستلم',
      'ar': 'بيانات المستلم',
    },
    'op264oan': {
      'en': 'بيانات المستلم',
      'ar': 'بيانات المستلم',
    },
    '4pv0hyxb': {
      'en': 'Enter the phone..',
      'ar': 'ادخل رقم الهاتف',
    },
    'hdgimnli': {
      'en': 'Enter the amount',
      'ar': 'ادخل المبلغ',
    },
    't7qtujsz': {
      'en': 'الاسم ',
      'ar': 'الاسم ',
    },
    'mbqy3rfh': {
      'en': 'ملاحظة',
      'ar': 'ملاحظة',
    },
    'k0cekypl': {
      'en': 'Confirm Send',
      'ar': 'تأكيد الإرسال',
    },
    'jbiz1bxu': {
      'en': 'Money transfer \$',
      'ar': 'ارسال اموال \$',
    },
    'a6engle2': {
      'en': 'Home',
      'ar': 'Home',
    },
  },
  // sinupmobile
  {
    '6on8ifu6': {
      'en': 'العربية',
      'ar': 'English',
    },
    'apbo0cl6': {
      'en': 'English',
      'ar': 'English',
    },
    'z5rnl4gv': {
      'en': 'Sign In',
      'ar': 'تسجيل الدخول',
    },
    'cc6a7j5z': {
      'en': 'phone number',
      'ar': 'رقم الهاتف',
    },
    't40ti8m0': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    'xmyi8oan': {
      'en': 'Sign In',
      'ar': 'تسجيل الدخول',
    },
    'ytq2j3fr': {
      'en': 'Forgot Password',
      'ar': 'نسيت كلمة المرور',
    },
    'l2achn15': {
      'en': 'phone number is required',
      'ar': 'رقم الهاتف مطلوب',
    },
    'zwwe878v': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'Please choose an option from the dropdown',
    },
    'xxf128ep': {
      'en': 'Password is required',
      'ar': 'كلمة المرور مطلوب',
    },
    'rel5ried': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'zeiai56q': {
      'en': 'Sign Up',
      'ar': 'إنشاء حساب',
    },
    'xpfd4ebd': {
      'en': 'phone number',
      'ar': 'رقم الهاتف',
    },
    'y8om4ggd': {
      'en': 'Password',
      'ar': 'كلمة المرور',
    },
    'l1zyacce': {
      'en': 'Confirm Password',
      'ar': 'تأكيد كلمة المرور',
    },
    'v3puly7i': {
      'en': 'Create Account',
      'ar': 'إنشاء حساب',
    },
    '7l213xuv': {
      'en': 'Or sign up with',
      'ar': 'او إنشاء حساب',
    },
    'fgxh1pgh': {
      'en': 'Continue with email',
      'ar': 'عبر البريد الإلكتروني',
    },
    'skxj7edh': {
      'en': 'Continue with Apple',
      'ar': 'حساب ابل',
    },
    'shg7vzkm': {
      'en': 'phone number is required',
      'ar': 'رقم الهاتف ملطلوب',
    },
    '7ds1pfuk': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'd4kwragx': {
      'en': 'Password is required',
      'ar': 'كلمة المرور مطلوب',
    },
    '2baz501z': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'Please choose an option from the dropdown',
    },
    'b6o3o81e': {
      'en': 'Confirm Password is required',
      'ar': 'تأكيد كلمة المرور مطلوب',
    },
    'z42pgzrk': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'Please choose an option from the dropdown',
    },
    'vlg5n9qr': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // notification
  {
    'fu80m797': {
      'en': 'Public',
      'ar': 'عام',
    },
    'u2qu76yg': {
      'en': 'Private',
      'ar': 'خاص',
    },
    '8ca9howf': {
      'en': 'Notifications',
      'ar': 'الإشعارات',
    },
    'xa8akksr': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // addwakeel
  {
    '8cfqxq6b': {
      'en': 'التسجيل ك وكيل',
      'ar': 'التسجيل ك وكيل',
    },
    '93o1mofc': {
      'en': 'سيتم مراجعة البيانات من قبل الادارة',
      'ar': 'سيتم مراجعة البيانات من قبل الادارة',
    },
    '5h1je6xh': {
      'en': 'الاسم كامل',
      'ar': 'الاسم كامل',
    },
    'vu8jvnqa': {
      'en': 'رقم البطاقة*',
      'ar': 'رقم البطاقة*',
    },
    'vavp93q9': {
      'en': 'رقم التواصل*',
      'ar': 'رقم التواصل*',
    },
    'd6dezw6p': {
      'en': 'المحافظة - المديرية - القرية',
      'ar': 'المحافظة - المديرية - القرية',
    },
    'xgibcoz9': {
      'en': 'العنوان ',
      'ar': 'العنوان ',
    },
    'ak2b9lnj': {
      'en': 'النشاط التجاري',
      'ar': 'النشاط التجاري',
    },
    'vrrhehzq': {
      'en': 'النشاط التجاري',
      'ar': 'النشاط التجاري',
    },
    'mbccux89': {
      'en': 'بقالة ',
      'ar': 'بقالة ',
    },
    'ncztj579': {
      'en': 'محل هواتف',
      'ar': 'محل هواتف',
    },
    '3xp8ow5m': {
      'en': 'فرد',
      'ar': 'فرد',
    },
    'd97vcsvk': {
      'en': 'مكتبة',
      'ar': 'مكتبة',
    },
    '9145ce7n': {
      'en': 'اخرى',
      'ar': 'اخرى',
    },
    '0kxhr5i9': {
      'en': 'ذكر',
      'ar': 'ذكر',
    },
    'm5yjl5yo': {
      'en': 'انثى',
      'ar': 'انثى',
    },
    'ttrly51a': {
      'en': 'وصف النشاط',
      'ar': 'وصف النشاط',
    },
    'v0xx37xk': {
      'en': 'صورة البطاقة الامامية',
      'ar': 'صورة البطاقة الامامية',
    },
    'q6jfet8v': {
      'en': 'صورة البطاقة الخلفية',
      'ar': 'صورة البطاقة الخلفية',
    },
    '9rq8velv': {
      'en': 'تأكيد',
      'ar': 'تأكيد',
    },
    'm70andvz': {
      'en': 'Please enter the patients full name.',
      'ar': '',
    },
    '04fqiw12': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '1vau0yjq': {
      'en': 'Please enter an age for the patient.',
      'ar': '',
    },
    'sbbmss1n': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'gqyugdtm': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'Please choose an option from the dropdown',
    },
    'lfp25qid': {
      'en': 'Please enter the date of birth of the patient.',
      'ar': '',
    },
    'srpf9jlk': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'Please choose an option from the dropdown',
    },
    'bryx4v8t': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'zxgj5avv': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'mjqwa51r': {
      'en': 'حساب الوكيل الخاص بك قيد المراجعة',
      'ar': 'حساب الوكيل الخاص بك قيد المراجعة',
    },
    '5tz3h918': {
      'en': 'الدعم',
      'ar': 'الدعم',
    },
    '5zscb0ce': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // dashboardwakeel
  {
    '4np8a3ii': {
      'en': 'خاص بالوكيل',
      'ar': 'خاص بالوكيل',
    },
    'gw7cetpi': {
      'en': 'المستوى',
      'ar': 'المستوى',
    },
    'i7myws9j': {
      'en': 'فريقي',
      'ar': 'فريقي',
    },
    'kxky0jw2': {
      'en': 'نشط',
      'ar': 'نشط',
    },
    'jocbchgv': {
      'en': 'خامل',
      'ar': 'خامل',
    },
    '3rpr1gvv': {
      'en': 'إضافة عميل',
      'ar': 'إضافة عميل',
    },
    'qlebsf5g': {
      'en': 'الاسم كامل',
      'ar': 'الاسم كامل',
    },
    'x2jcajb7': {
      'en': 'العمر*',
      'ar': 'العمر*',
    },
    'gadwvy3j': {
      'en': 'رقم الهاتف',
      'ar': 'رقم الهاتف',
    },
    'jlxsw3ml': {
      'en': 'العنوان*',
      'ar': 'العنوان*',
    },
    '09ude3ws': {
      'en': 'ذكر',
      'ar': 'ذكر',
    },
    '8ryho0ow': {
      'en': 'انثى',
      'ar': 'انثى',
    },
    '8u32y421': {
      'en': 'ملاحظات',
      'ar': 'ملاحظات',
    },
    'g9em62bn': {
      'en': 'تأكيد',
      'ar': 'تأكيد',
    },
    'n91btcd6': {
      'en': 'Please enter the patients full name.',
      'ar': '',
    },
    '6htym3b6': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'cuvy9gbp': {
      'en': 'Please enter an age for the patient.',
      'ar': '',
    },
    'hzrwzatb': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'resks9o3': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'Please choose an option from the dropdown',
    },
    'n5cvp5yo': {
      'en': 'Please enter the date of birth of the patient.',
      'ar': '',
    },
    '4rrtn3df': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    'lc1d7w5m': {
      'en': 'Field is required',
      'ar': 'الحقل مطلوب',
    },
    'kmv1sd4w': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'n5wpybof': {
      'en': 'النسبة',
      'ar': 'النسبة',
    },
    'uxpdu8pg': {
      'en': 'نسبة العموله للوكلاء ',
      'ar': 'نسبة العموله للوكلاء ',
    },
    'h85dg7he': {
      'en': 'النسبة تتغير كل فتره ',
      'ar': 'النسبة تتغير كل فتره ',
    },
    'hecr3liv': {
      'en': '%',
      'ar': '%',
    },
    'll7ww1o2': {
      'en': 'يمن موبايل',
      'ar': 'يمن موبايل',
    },
    '89t8g9hb': {
      'en': '%',
      'ar': '%',
    },
    '6zlz6obf': {
      'en': 'يو',
      'ar': 'يو',
    },
    'kw9kg95q': {
      'en': '%',
      'ar': '%',
    },
    'b8ncwzya': {
      'en': 'سبأفون',
      'ar': 'سبأفون',
    },
    'jcbw7hl6': {
      'en': '%',
      'ar': '%',
    },
    '6xqtcq4p': {
      'en': 'واي',
      'ar': 'واي',
    },
    '8404kal8': {
      'en': '%',
      'ar': '%',
    },
    'zo0sd96c': {
      'en': '4G',
      'ar': '4G',
    },
    'dwprlg8g': {
      'en': '%',
      'ar': '%',
    },
    'et9gx3rq': {
      'en': 'الانترنت المنزلي',
      'ar': 'الانترنت المنزلي',
    },
    'xkav1gj0': {
      'en': 'وكلاء في المستوى الاول',
      'ar': 'وكلاء في المستوى الاول',
    },
    'rz8z9005': {
      'en': 'المستوى',
      'ar': 'المستوى',
    },
    '6xlrg3go': {
      'en': 'العموله',
      'ar': 'العموله',
    },
    'vj2n2d5i': {
      'en': 'تم ارسال العموله لـ',
      'ar': 'تم ارسال العموله لـ',
    },
    '7kleqqem': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // clintwakeel
  {
    'k24c3zoy': {
      'en': 'عميل خاص بي',
      'ar': 'عميل خاص بي',
    },
    'b9v0w12j': {
      'en': 'اجمالي مبلغ الشحن ',
      'ar': 'اجمالي مبلغ الشحن ',
    },
    'zj8rfu2c': {
      'en': 'يمن موبايل',
      'ar': 'يمن موبايل',
    },
    'uzo63877': {
      'en': 'يو',
      'ar': 'يو',
    },
    'rln6vzx8': {
      'en': 'واي',
      'ar': 'واي',
    },
    '7v4ctvl2': {
      'en': 'سبأفون',
      'ar': 'سبأفون',
    },
    'cmvvxzbc': {
      'en': 'ارسال العمولة',
      'ar': 'ارسال العمولة',
    },
    'vylsre18': {
      'en': 'اجمالي العموله',
      'ar': 'اجمالي العموله',
    },
    'vcasxmax': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    '2c7jg49e': {
      'en': 'ارسال ',
      'ar': 'ارسال ',
    },
    '5jjha494': {
      'en': 'اضافة العمليات  الى حسابي ',
      'ar': 'اضافة عمليات العميل الى حسابي ',
    },
    'dety98yv': {
      'en': 'المبلغ مطلوب',
      'ar': 'اجمالي العموله is required',
    },
    '687vnv7p': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    '0lp0qxp0': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // AGENTDASH
  {
    'tnn4mlxz': {
      'en': 'الطلبات',
      'ar': 'الطلبات',
    },
    'xnbrf1vh': {
      'en': 'Inspector Name',
      'ar': '',
    },
    'j2di8uvj': {
      'en': 'Title',
      'ar': '',
    },
    '3qjbhf4y': {
      'en': 'Inspector Name',
      'ar': '',
    },
    'ynjvsw4e': {
      'en': 'Title',
      'ar': '',
    },
    '26y2no10': {
      'en': 'نشط',
      'ar': 'نشط',
    },
    'yumxkmd0': {
      'en': 'مقيد',
      'ar': 'مقيد',
    },
    'mlubk4ei': {
      'en': 'الوكلاء',
      'ar': 'الوكلاء',
    },
    'ne08e4jz': {
      'en': '•',
      'ar': '',
    },
  },
  // Product3Clothing
  {
    '3gd66hxd': {
      'en': '\$',
      'ar': '\$',
    },
    'ts7ya404': {
      'en': 'ري',
      'ar': 'ري',
    },
    'u2dlw5ar': {
      'en': 'TextField',
      'ar': '',
    },
    'p0e5inme': {
      'en': 'العنوان',
      'ar': 'العنوان',
    },
    'vtvl276j': {
      'en': 'رقم الهاتف',
      'ar': 'رقم الهاتف',
    },
    'g9yrtu95': {
      'en': 'الاسم',
      'ar': 'الاسم',
    },
    'rfhceqje': {
      'en': 'العنوان is required',
      'ar': '',
    },
    'clfxdflo': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'يرجى اختيار خيار',
    },
    '7rpj4t21': {
      'en': 'رقم الهاتف is required',
      'ar': '',
    },
    'yixd4jyg': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'du6u5cq7': {
      'en': 'الاسم is required',
      'ar': '',
    },
    'kdd1hu26': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'Please choose an option from the dropdown',
    },
    'bd9eg0o3': {
      'en': 'الدفع بالدولار ',
      'ar': 'الدفع بالدولار ',
    },
    '3g9qaisy': {
      'en': 'الدفع بالريال اليمني',
      'ar': 'الدفع بالريال اليمني',
    },
    'varr0d8c': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // AGENTS
  {
    'x9bf0ppf': {
      'en': 'اجمالي مبلغ الشحن ',
      'ar': 'اجمالي مبلغ الشحن ',
    },
    'ui20rx05': {
      'en': 'يمن موبايل',
      'ar': 'يمن موبايل',
    },
    'dpfon7qn': {
      'en': 'يو',
      'ar': 'يو',
    },
    '5fom5x24': {
      'en': 'واي',
      'ar': 'واي',
    },
    '3wntm2xo': {
      'en': 'سبأفون',
      'ar': 'سبأفون',
    },
    'xv0ycfo0': {
      'en': 'يمن فورجي',
      'ar': 'يمن فورجي',
    },
    '110mtuka': {
      'en': 'الانترنت المنزلي',
      'ar': 'الانترنت المنزلي',
    },
    'hs7qpt3c': {
      'en': 'ارسال العمولة',
      'ar': 'ارسال العمولة',
    },
    '3s2egp1r': {
      'en': 'اجمالي العموله',
      'ar': 'اجمالي العموله',
    },
    'pxcyfh8r': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    'w81qmxlm': {
      'en': 'ارسال ',
      'ar': 'ارسال ',
    },
    '5ikx4xo2': {
      'en': 'المبلغ مطلوب',
      'ar': 'اجمالي العموله is required',
    },
    '0artvphq': {
      'en': 'Please choose an option from the dropdown',
      'ar': 'اختر خيار',
    },
    'ae0741ko': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // homenew
  {
    'r8sn7mrn': {
      'en': 'مرحبـا',
      'ar': 'مرحبـا',
    },
    'j74hr185': {
      'en': 'إضغط للتحديث',
      'ar': 'إضغط للتحديث',
    },
    'e23lsclm': {
      'en': 'دولار امريكي',
      'ar': 'دولار امريكي',
    },
    '7s1g9dev': {
      'en': '***',
      'ar': '***',
    },
    'o6kqpwe5': {
      'en': 'ريـال يمني',
      'ar': 'ريـال يمني',
    },
    'yll4bnjc': {
      'en': '***',
      'ar': '***',
    },
    'v2fp5pgd': {
      'en': 'الشحن والسداد',
      'ar': 'الشحن والسداد',
    },
    '2iysr3je': {
      'en': 'الفواتير',
      'ar': 'الفواتير',
    },
    'puf308ry': {
      'en': 'المتجر',
      'ar': 'المتجر',
    },
    'dlgl19gy': {
      'en': 'الألعاب',
      'ar': 'الألعاب',
    },
    '0k118aqq': {
      'en': 'البرامج',
      'ar': 'البرامج',
    },
    'v68t4zhh': {
      'en': 'البطاقات',
      'ar': 'البطاقات',
    },
    '5eteodu9': {
      'en': 'تغذية المحفظة',
      'ar': 'تغذية المحفظة',
    },
    'cia6eqn8': {
      'en': 'تحويل اموال',
      'ar': 'تحويل اموال',
    },
    'uqh9p3uq': {
      'en': 'الفقية وكلاء',
      'ar': 'الفقية وكلاء',
    },
    '1mvz1dni': {
      'en': 'الــكل',
      'ar': 'الــكل',
    },
    'g2uw6470': {
      'en': 'العمليات',
      'ar': 'العمليات',
    },
    's1rzzwn8': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '4ew5va4f': {
      'en': 'Home',
      'ar': '',
    },
  },
  // proofile
  {
    'rbeaak0o': {
      'en': 'الملف الشخصي',
      'ar': 'الملف الشخصي',
    },
    'hw9dioxu': {
      'en': 'مكافأتك',
      'ar': 'مكافأتك',
    },
    'sp7er12n': {
      'en': 'رقم الحساب',
      'ar': 'رقم الحساب',
    },
    '75b220q7': {
      'en': 'تابع الوكيل',
      'ar': 'تابع الوكيل',
    },
    '1n0fjpwz': {
      'en': 'الملف الشخصي',
      'ar': 'الملف الشخصي',
    },
    'u468c7ez': {
      'en': 'الإعدادات',
      'ar': 'الإعدادات',
    },
    'q2c8fusu': {
      'en': 'الدعم والمساعدة',
      'ar': 'الدعم والمساعدة',
    },
    'ajj1cbrh': {
      'en': 'اللغة',
      'ar': 'اللغة',
    },
    'ugl3dfmb': {
      'en': 'الشروط والخصوصية',
      'ar': 'الشروط والخصوصية',
    },
    'rr7rgvoa': {
      'en': 'شارك الفقية موبايل',
      'ar': 'شارك الفقية موبايل',
    },
    'hsccnlb5': {
      'en': 'تسجيل وكيل ',
      'ar': 'تسجيل وكيل ',
    },
    'fvemd8na': {
      'en': 'فريقي /الوكلاء',
      'ar': 'فريقي /الوكلاء',
    },
    'zgz0pw6n': {
      'en': 'تسجيل الخروج',
      'ar': 'تسجيل الخروج',
    },
    'girlfrx4': {
      'en': 'BY OG CODE',
      'ar': 'BY OG CODE',
    },
    'yl71n1sg': {
      'en': 'FM1.1.2',
      'ar': 'FM1.1.2',
    },
    'kk24e2eg': {
      'en': 'Profile',
      'ar': 'البروفايل',
    },
  },
  // raseedym
  {
    'rwrqx2cu': {
      'en': 'الشحن والسداد',
      'ar': 'الشحن والسداد',
    },
    'bfbnrcfv': {
      'en': 'رقم الهاتف ',
      'ar': 'رقم الهاتف ',
    },
    'd498iep2': {
      'en': 'رقم الهاتف مطلوب',
      'ar': '',
    },
    'bb3jt52o': {
      'en': 'الرجاء ادخال الرقم بطريقة صحيحة ',
      'ar': '',
    },
    '3udjq193': {
      'en': 'الرجاء ادخال الرقم بطريقة صحيحة ',
      'ar': '',
    },
    '6ejjqe7p': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    '8e99adet': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '2ttf7tlk': {
      'en': 'إستعلام',
      'ar': 'إستعلام',
    },
    's9uedxlf': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    'uy3xmpq3': {
      'en': 'فوترة',
      'ar': 'فوترة',
    },
    's7wvrv7o': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    '2tg3sd9d': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    'ev95bcxc': {
      'en': 'باقات فورجي',
      'ar': 'باقات فورجي',
    },
    'jv4ox8vc': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'ux1ttge7': {
      'en': 'باقات ثريجي',
      'ar': 'باقات ثريجي',
    },
    '9f9m5q2o': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'pfy759e8': {
      'en': 'باقات يابلاش',
      'ar': 'باقات يابلاش',
    },
    'mljl0lbp': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'qlql66id': {
      'en': 'باقات الرسايل',
      'ar': 'باقات الرسايل',
    },
    '296o7l72': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '93b999as': {
      'en': 'باقات تواصل',
      'ar': 'باقات تواصل',
    },
    'zgpgl158': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'cnc7c4h9': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'xod6b9ut': {
      'en': 'فئات',
      'ar': 'فئات',
    },
    '6nvjvth3': {
      'en': 'وحدات سبأفون',
      'ar': 'وحدات سبأفون',
    },
    'l6x1xff3': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'w5iegoih': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'lff8yiu6': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    'gbjka1dp': {
      'en': 'باقات فورجي',
      'ar': 'باقات فورجي',
    },
    '6zms47c6': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'n6y6gbft': {
      'en': 'باقات ثريجي',
      'ar': 'باقات ثريجي',
    },
    't07kzdm5': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'ig1kj6mj': {
      'en': 'باقات يابلاش',
      'ar': 'باقات يابلاش',
    },
    'b3wjr7ek': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '9vjiwbue': {
      'en': 'باقات الرسايل',
      'ar': 'باقات الرسايل',
    },
    'oa1xvc3e': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'ara0lh40': {
      'en': 'باقات تواصل',
      'ar': 'باقات تواصل',
    },
    '9ec6pbaf': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'nvba7d2g': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    '1wuv9apt': {
      'en': 'فئات',
      'ar': 'فئات',
    },
    'q7yqiwje': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'hmipwm70': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    'ga3gkpcb': {
      'en': 'المبلغ is required',
      'ar': '',
    },
    'rqhgchjq': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    'qz9zissk': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'q8ya7r5h': {
      'en': 'إستعلام',
      'ar': 'إستعلام',
    },
    'uedfkyt3': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    '3knwb77z': {
      'en': 'فوترة',
      'ar': 'فوترة',
    },
    '088sc10h': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    '9fzh4tyu': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    'gr71sdxu': {
      'en': 'باقات يو فورجي ',
      'ar': 'باقات يو فورجي ',
    },
    'wqcw4vuf': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '1kp2sjk3': {
      'en': 'باقات يو ثري جي ',
      'ar': 'باقات يو ثري جي ',
    },
    'ztispuzx': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'r66twlz1': {
      'en': 'باقات يو اخرى',
      'ar': 'باقات يو اخرى',
    },
    '0299li3i': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    's78qth8n': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    '1b8sx45b': {
      'en': 'مبلغ',
      'ar': 'مبلغ',
    },
    '0qngd8wc': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    '64zl2ep6': {
      'en': 'المبلغ مطلوب',
      'ar': 'المبلغ مطلوب',
    },
    'uoj1vu71': {
      'en': 'اقل مبلغ هو300ريال',
      'ar': 'اقل مبلغ هو300ريال',
    },
    'oa7fqj9g': {
      'en': 'المبلغ مطلوب',
      'ar': 'المبلغ مطلوب',
    },
    'a9alf1qw': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    '1jrxb2uu': {
      'en': 'فئات',
      'ar': 'فئات',
    },
    'kbpadalu': {
      'en': 'وحدات يو',
      'ar': 'وحدات يو',
    },
    'odmvezyw': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'pfcesn59': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'a9j6rrsv': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    'y9bxd04q': {
      'en': 'باقات يو فورجي ',
      'ar': 'باقات يو فورجي ',
    },
    '3izhxuqu': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'tr809tzg': {
      'en': 'باقات يو ثري جي ',
      'ar': 'باقات يو ثري جي ',
    },
    'nydvc4co': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '3ulw3vgq': {
      'en': 'باقات يو اخرى',
      'ar': 'باقات يو اخرى',
    },
    '3ajugiln': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'zroaqa3k': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'ik9ponpr': {
      'en': 'مبلغ',
      'ar': 'مبلغ',
    },
    '1vxevjmy': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    'gbqszt5c': {
      'en': 'المبلغ is required',
      'ar': '',
    },
    'ml15f9o4': {
      'en': 'اقل  مبلغ هو300ريال',
      'ar': 'اقل  مبلغ هو300ريال',
    },
    'c9olci8t': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'w2y4cql5': {
      'en': 'فئات',
      'ar': 'فئات',
    },
    's1a860z9': {
      'en': 'وحدات يو',
      'ar': 'وحدات يو',
    },
    'qy32k14s': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'k7muwe39': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    '3tjnck7i': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'fywu5n7d': {
      'en': 'إستعلام',
      'ar': 'إستعلام',
    },
    'ugdg9x99': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    '4eyvgleb': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    'mndisogg': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    '6wk881qa': {
      'en': 'باقات',
      'ar': 'باقات',
    },
    'pojt4o5s': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '2bdwj7xg': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'zaz0jer3': {
      'en': 'فئات',
      'ar': 'فئات',
    },
    '0y4djcis': {
      'en': 'وحدات واي',
      'ar': 'وحدات واي',
    },
    'resmdoi9': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'lv7v7pnl': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'hxp2lisc': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'qobvtxlw': {
      'en': 'تسديد الـسلفة',
      'ar': 'تسديد الـسلفة',
    },
    't9ay76ve': {
      'en': 'الرقم متسلف',
      'ar': 'الرقم متسلف',
    },
    'pvcj4fpt': {
      'en': 'حدث خطأ بالإستعلام',
      'ar': 'حدث خطأ بالإستعلام',
    },
    '19submcq': {
      'en': 'الرقم غير متسلف',
      'ar': 'الرقم غير متسلف',
    },
    'nftag3er': {
      'en': 'إستعلام',
      'ar': 'إستعلام',
    },
    'xoe48v6w': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    'vodhwvld': {
      'en': 'فوترة',
      'ar': 'فوترة',
    },
    'j9g1ziiw': {
      'en': 'دفع مسبق',
      'ar': 'دفع مسبق',
    },
    'aclania3': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    'byi9a07e': {
      'en': 'باقات ومزايا فورجي',
      'ar': 'باقات ومزايا فورجي',
    },
    'r5ruqvux': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'yyaejxqu': {
      'en': 'باقات ومزايا ثريجي',
      'ar': 'باقات ومزايا ثريجي',
    },
    'r2pxn0jx': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    't0zg6scm': {
      'en': 'باقات فولتي فورجي',
      'ar': 'باقات فولتي فورجي',
    },
    '4nv5kkhs': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '20dfpkn7': {
      'en': 'باقات اخرى',
      'ar': 'باقات اخرى',
    },
    '1a2eovbu': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'qm18236g': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    '4f4n3ny1': {
      'en': 'مبلغ',
      'ar': 'مبلغ',
    },
    'bu21t0dr': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    'rrusy9s5': {
      'en': 'المبلغ is required',
      'ar': '',
    },
    'nudi00ot': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    'm3wb8vpd': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    '94hw0acn': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    'ovif81ka': {
      'en': 'باقات ومزايا فورجي',
      'ar': 'باقات ومزايا فورجي',
    },
    '1zpakjtl': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'ftkei1x8': {
      'en': 'باقات ومزايا ثريجي',
      'ar': 'باقات ومزايا ثريجي',
    },
    'shzfds1e': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '3bkgto7m': {
      'en': 'باقات فولتي فورجي',
      'ar': 'باقات فولتي فورجي',
    },
    '70hlubtx': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'tblejq50': {
      'en': 'باقات اخرى',
      'ar': 'باقات اخرى',
    },
    '4665idhh': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'gme61esw': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'cg2h2a3n': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // network
  {
    'mkmt8qd0': {
      'en': 'الفواتير',
      'ar': 'الفواتير',
    },
    '12vpn5ac': {
      'en': 'رقم الهاتف ',
      'ar': 'رقم الهاتف ',
    },
    'ix9nfw9o': {
      'en': 'رقم الهاتف مطلوب',
      'ar': '',
    },
    'rb68pfi1': {
      'en': 'الرجاء ادخال الرقم بطريقة صحيحة ',
      'ar': '',
    },
    'dds1ar79': {
      'en': 'الرجاء ادخال الرقم بطريقة صحيحة ',
      'ar': '',
    },
    'smawn4n8': {
      'en': 'Please choose an option from the dropdown',
      'ar': '',
    },
    't3a8ifth': {
      'en': 'الإشتراك',
      'ar': 'الإشتراك',
    },
    'u35vpg98': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'a2vpwto5': {
      'en': 'إستعلام',
      'ar': 'إستعلام',
    },
    '2l4jwzgt': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    '44l67lmz': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'wbdbvuzg': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'lyo5wv1n': {
      'en': 'تغيير الإشتراك',
      'ar': 'تغيير الإشتراك',
    },
    '0tj54pyw': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    '1wnw8v2d': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'sylk5s2g': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'zy5jauu1': {
      'en': 'إستعلام',
      'ar': 'إستعلام',
    },
    '47u7zpio': {
      'en': 'الباقات',
      'ar': 'الباقات',
    },
    'e7oyhc9p': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'oxndia12': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'ly52oe0t': {
      'en': 'مبلغ',
      'ar': 'مبلغ',
    },
    'dlg6q9zu': {
      'en': 'إستمرار',
      'ar': 'إستمرار',
    },
    'g305c17p': {
      'en': 'المبلغ',
      'ar': 'المبلغ',
    },
    'k0s7uwvd': {
      'en': 'المبلغ is required',
      'ar': '',
    },
    '7ea12mij': {
      'en': 'اقل  مبلغ هو300ريال',
      'ar': 'اقل  مبلغ هو300ريال',
    },
    'hacfqv7f': {
      'en': '',
      'ar': '',
    },
    '0ot43q3z': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // FILTER
  {
    'zwvh2mad': {
      'en': 'العمليات',
      'ar': 'العمليات',
    },
    'pits56aw': {
      'en': 'رقم العملية',
      'ar': 'رقم العملية',
    },
    'o4qcalcv': {
      'en': 'مجموع العمليات',
      'ar': 'مجموع العمليات',
    },
    'pvx3fuk4': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'qeufhcgh': {
      'en': 'مجموع العمليات',
      'ar': 'مجموع العمليات',
    },
    'uanse51m': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '4v8cssp3': {
      'en': 'مجموع العمليات',
      'ar': 'مجموع العمليات',
    },
    '8txc9ucm': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'kpf67ras': {
      'en': 'مجموع العمليات',
      'ar': 'مجموع العمليات',
    },
    'lywxw8mh': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'sgpygdap': {
      'en': 'مجموع العمليات',
      'ar': 'مجموع العمليات',
    },
    'ougu9xcy': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'iwvngt48': {
      'en': 'مجموع العمليات',
      'ar': 'مجموع العمليات',
    },
    'pyhb75yn': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'hfvwl9lf': {
      'en': 'مجموع العمليات',
      'ar': 'مجموع العمليات',
    },
    '2e8z09ig': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'btmgv6p7': {
      'en': 'برامج',
      'ar': 'برامج',
    },
    'rzvk76yr': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '8khh7fdn': {
      'en': 'بطاقات',
      'ar': 'بطاقات',
    },
    '6jfyukx9': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'vebg069o': {
      'en': 'كل العمليات',
      'ar': 'كل العمليات',
    },
    'r1lc6dsm': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'adjp2v66': {
      'en': 'Process',
      'ar': 'العمليات',
    },
  },
  // ofapp
  {
    'h0mwom51': {
      'en': 'مرحلة تطوير',
      'ar': 'مرحلة تطوير',
    },
    'k5l2n14b': {
      'en': 'تــحديث ',
      'ar': 'تــحديث ',
    },
    'xad08q75': {
      'en': 'التواصل مع الدعم',
      'ar': 'التواصل مع الدعم',
    },
    '77gweumo': {
      'en': 'مرحلة تطوير',
      'ar': 'مرحلة تطوير',
    },
    'hfxlrkrf': {
      'en': 'Home',
      'ar': '',
    },
  },
  // priv
  {
    'hadr92df': {
      'en': 'سياسة الخصوصية وشروط الاستخدام \n',
      'ar': 'سياسة الخصوصية وشروط الاستخدام \n',
    },
    'qtyy0mjy': {
      'en': '2025',
      'ar': '2025',
    },
    'nxb0d80k': {
      'en':
          '1. المعلومات التي نجمعها:*\nنجمع المعلومات الضرورية لتقديم خدماتنا لك، والتي تشمل:\n*   *معلومات الحساب:* مثل اسمك ورقم هاتفك وعنوان بريدك الإلكتروني.\n*   *معلومات مالية:* بيانات المعاملات الخاصة بتعبئة الرصيد وشراء الباقات والألعاب (مثل المبلغ وتاريخ العملية). *ملاحظة:* تتم عمليات الدفع الإلكتروني عبر بوابات دفع طرف ثالث مؤمنة، ولا نقوم بتخزين أو معالجة بيانات بطاقتك الائتمانية أو البنكية مباشرة على تطبيقنا.\n*   *معلومات الاستخدام:* بيانات حول كيفية استخدامك للتطبيق، مثل الصفحات التي تزورها والميزات التي تستخدمها.\n\n*2. كيفية استخدامنا لمعلوماتك:*\nنستخدم بياناتك للأغراض التالية فقط:\n*   تشغيل التطبيق وتقديم الخدمات لك (تعبئة الرصيد، شراء الباقات، إلخ).\n*   معالجة المعاملات المالية والتحقق منها.\n*   تحسين تجربتك وتطوير خدمات جديدة.\n*   إرسال إشعارات مهمة تتعلق بحسابك أو التحديثات.\n\n*3. مشاركة المعلومات:*\n*لا نبيع بياناتك الشخصية لأطراف ثالثة.* قد نشارك معلوماتك مع:\n*   *مزودي الخدمة:* مع شركائنا الموثوقين (مثل شركات الاتصالات ومقدمي خدمات الدفع) فقط لتقديم الخدمة المطلوبة لك.\n*   *الالتزام القانوني:* عندما يقتضي القانون ذلك أو للاستجابة لطلب رسمي من سلطة حكومية.\n\n*4. أمان معلوماتك:*\nنحن نعتمد إجراءات أمنية تقنية وإدارية متنوعة لحماية بياناتك الشخصية من الوصول غير المصرح به أو الضياع أو الاستخدام غير القانوني.\n\n*5. حقوقك:*\nلديك الحق في الوصول إلى معلوماتك الشخصية التي نمتلكها وتصحيحها أو طلب حذفها، وفقًا للقوانين والتشريعات المحلية المعمول بها.\n\n*6. شروط الاستخدام:*\n*   يجب أن تكون مؤهلاً قانونًا لإنشاء حساب واستخدام الخدمات المالية.\n*   أنت مسؤول عن الحفاظ على سرية معلومات حسابك وكلمة المرور.\n*   يُحظر استخدام التطبيق لأي أنشطة غير قانونية أو احتيالية.\n*   نحتفظ بالحق في تعليق أو إغلاق حسابك في حال انتهاكك لهذه الشروط.\n\n*7. التحديثات على هذه السياسة:*\nقد نقوم بتحديث هذه السياسة من وقت لآخر. وسنقوم بإعلامك بأي تغييرات جوهرية عبر التطبيق أو عبر البريد الإلكتروني.\n\n*8. الاتصال بنا:*\nإذا كان لديك أي استفسارات حول سياسة الخصوصية أو شروط الاستخدام، يرجى التواصل معنا على: 967783380906\n*[البريد الإلكتروني للدعم -  support@alfaqih.com]*',
      'ar':
          '1. المعلومات التي نجمعها:*\nنجمع المعلومات الضرورية لتقديم خدماتنا لك، والتي تشمل:\n*   *معلومات الحساب:* مثل اسمك ورقم هاتفك وعنوان بريدك الإلكتروني.\n*   *معلومات مالية:* بيانات المعاملات الخاصة بتعبئة الرصيد وشراء الباقات والألعاب (مثل المبلغ وتاريخ العملية). *ملاحظة:* تتم عمليات الدفع الإلكتروني عبر بوابات دفع طرف ثالث مؤمنة، ولا نقوم بتخزين أو معالجة بيانات بطاقتك الائتمانية أو البنكية مباشرة على تطبيقنا.\n*   *معلومات الاستخدام:* بيانات حول كيفية استخدامك للتطبيق، مثل الصفحات التي تزورها والميزات التي تستخدمها.\n\n*2. كيفية استخدامنا لمعلوماتك:*\nنستخدم بياناتك للأغراض التالية فقط:\n*   تشغيل التطبيق وتقديم الخدمات لك (تعبئة الرصيد، شراء الباقات، إلخ).\n*   معالجة المعاملات المالية والتحقق منها.\n*   تحسين تجربتك وتطوير خدمات جديدة.\n*   إرسال إشعارات مهمة تتعلق بحسابك أو التحديثات.\n\n*3. مشاركة المعلومات:*\n*لا نبيع بياناتك الشخصية لأطراف ثالثة.* قد نشارك معلوماتك مع:\n*   *مزودي الخدمة:* مع شركائنا الموثوقين (مثل شركات الاتصالات ومقدمي خدمات الدفع) فقط لتقديم الخدمة المطلوبة لك.\n*   *الالتزام القانوني:* عندما يقتضي القانون ذلك أو للاستجابة لطلب رسمي من سلطة حكومية.\n\n*4. أمان معلوماتك:*\nنحن نعتمد إجراءات أمنية تقنية وإدارية متنوعة لحماية بياناتك الشخصية من الوصول غير المصرح به أو الضياع أو الاستخدام غير القانوني.\n\n*5. حقوقك:*\nلديك الحق في الوصول إلى معلوماتك الشخصية التي نمتلكها وتصحيحها أو طلب حذفها، وفقًا للقوانين والتشريعات المحلية المعمول بها.\n\n*6. شروط الاستخدام:*\n*   يجب أن تكون مؤهلاً قانونًا لإنشاء حساب واستخدام الخدمات المالية.\n*   أنت مسؤول عن الحفاظ على سرية معلومات حسابك وكلمة المرور.\n*   يُحظر استخدام التطبيق لأي أنشطة غير قانونية أو احتيالية.\n*   نحتفظ بالحق في تعليق أو إغلاق حسابك في حال انتهاكك لهذه الشروط.\n\n*7. التحديثات على هذه السياسة:*\nقد نقوم بتحديث هذه السياسة من وقت لآخر. وسنقوم بإعلامك بأي تغييرات جوهرية عبر التطبيق أو عبر البريد الإلكتروني.\n\n*8. الاتصال بنا:*\nإذا كان لديك أي استفسارات حول سياسة الخصوصية أو شروط الاستخدام، يرجى التواصل معنا على: 967783380906\n*[البريد الإلكتروني للدعم -  support@alfaqih.com]*',
    },
    '64015gv8': {
      'en': 'الدعم',
      'ar': 'الدعم',
    },
    'onixc3wu': {
      'en': 'Home',
      'ar': 'الرئيسية',
    },
  },
  // loading0
  {
    'tp7yh69m': {
      'en': 'Home',
      'ar': 'البروفايل',
    },
  },
  // onBoardComplete_modal
  {
    'upmti9d5': {
      'en': 'Congratulations!!',
      'ar': 'مبروك!',
    },
    'j1o2gqxn': {
      'en':
          'Review account. You will be redirected to the home page during the repetition of the command.',
      'ar':
          'حسابك قيد المراجعة . ستتم إعادة توجيهك إلى الصفحة الرئيسية خلال ثوانٍ قليلة.',
    },
  },
  // LogoutConfirm_Modal
  {
    'a68c7jwy': {
      'en': 'Logout',
      'ar': 'تسجيل الخروج',
    },
    '50ivrv6h': {
      'en': 'Are you sure you want to log out?',
      'ar': 'هل أنت متأكد أنك تريد تسجيل الخروج؟',
    },
    'p0z4sjdl': {
      'en': 'Cancel',
      'ar': 'إلغاء',
    },
    'a6j51z22': {
      'en': 'Yes, Logout',
      'ar': 'نعم ، تسجيل الخروج',
    },
  },
  // suregamesappscards
  {
    'vci3owjg': {
      'en': 'Checkout',
      'ar': 'الدفع',
    },
    'qfhbtqmj': {
      'en': 'status',
      'ar': 'الحالة',
    },
    'x47xeb6e': {
      'en': 'ID',
      'ar': 'رقم اللاعب',
    },
    '5z57glwx': {
      'en': 'ID',
      'ar': 'رقم اللاعب',
    },
    'nl010qqw': {
      'en': 'zone_id',
      'ar': 'رقم المنطقة',
    },
    'jxabw0ab': {
      'en': 'ID',
      'ar': 'ID',
    },
    'mmp11bry': {
      'en': 'ID',
      'ar': 'ID',
    },
    '2cvj0gqh': {
      'en': 'Price',
      'ar': 'السعر',
    },
    '32lv8aqw': {
      'en': '\$',
      'ar': 'دولار امريكي',
    },
    '7kt9d6ab': {
      'en': 'Riyal Yemeni',
      'ar': 'ريال يمني',
    },
    '7iazxqs7': {
      'en': 'Payment via wallet YER',
      'ar': 'الدفع من الرصيد اليمني',
    },
    '1r6ghi6q': {
      'en': 'Payment via wallet \$',
      'ar': 'الدفع من رصيد الدولار',
    },
  },
  // searchprocece
  {
    '4cd34tpl': {
      'en': 'status',
      'ar': 'الحالة',
    },
    'ur09hhi2': {
      'en': 'RESULT',
      'ar': 'النتيجة',
    },
    'xp5ezbqx': {
      'en': 'reference',
      'ar': 'رقم العملية',
    },
    '0enjzpi2': {
      'en': 'BACK',
      'ar': 'رجوع',
    },
    'dpua00zy': {
      'en': 'Confirm',
      'ar': 'تاكيد',
    },
  },
  // suregamesappscardsdontapi
  {
    'zwatp0y8': {
      'en': 'Checkout',
      'ar': 'الدفع',
    },
    '2jutsg5c': {
      'en': 'status',
      'ar': 'الحالة',
    },
    'vpcwshjx': {
      'en': 'ID',
      'ar': 'رقم اللاعب',
    },
    'wpr4gvbm': {
      'en': 'ID',
      'ar': 'رقم اللاعب',
    },
    'gstnvh61': {
      'en': 'zone_id',
      'ar': 'رقم المنطقة',
    },
    'f7hvyh1w': {
      'en': 'ID',
      'ar': 'ID',
    },
    'moy7846v': {
      'en': 'ID',
      'ar': 'ID',
    },
    'ekb4o1br': {
      'en': 'Price',
      'ar': 'تفاصيل السعر',
    },
    'gu6rpgdf': {
      'en': '\$',
      'ar': 'دولار',
    },
    'k3thp8gk': {
      'en': 'Riyal Yemeni',
      'ar': 'ريال يمني',
    },
    '218p4byi': {
      'en': 'Payment via wallet YER',
      'ar': 'الدفع من رصيد الريال اليمني',
    },
    'dchwsk7d': {
      'en': 'Payment via wallet \$',
      'ar': 'الدفع من رصيد الدولار',
    },
  },
  // network2
  {
    'rdxwpdth': {
      'en': 'يمن فورجي (4G)',
      'ar': 'يمن فورجي (4G)',
    },
    '7zhlv5jt': {
      'en': 'الإنترنت الأرضي (ADSL)',
      'ar': 'الإنترنت الأرضي (ADSL)',
    },
    '3yruv9m5': {
      'en': 'الهاتف الأرضي',
      'ar': 'الهاتف الأرضي',
    },
    'notamr3h': {
      'en': 'الكهرباء',
      'ar': 'الكهرباء',
    },
  },
  // PROCESSSHAHNDITAIL
  {
    'vpcy2bhl': {
      'en': 'نتيجة الطلب',
      'ar': 'نتيجة الطلب',
    },
    'oq4o21sh': {
      'en': 'نتيجة الطلب',
      'ar': 'نتيجة الطلب',
    },
    '35oom7xm': {
      'en': 'رقم العملية',
      'ar': 'رقم العملية',
    },
    '1uuiez9z': {
      'en': 'تاريخ العملية',
      'ar': 'تاريخ العملية',
    },
    'slyplv8o': {
      'en': 'حالة العملية',
      'ar': 'حالة العملية',
    },
    'qgh11kxw': {
      'en': 'نوع العملية',
      'ar': 'نوع العملية',
    },
    'majomwxj': {
      'en': 'الرصيد',
      'ar': 'الرصيد',
    },
    '56jbvq53': {
      'en': 'بطاقات',
      'ar': 'بطاقات',
    },
    '050zxyfv': {
      'en': 'الفواتير',
      'ar': 'الفواتير',
    },
    'c0yi7u6y': {
      'en': 'برامج',
      'ar': 'برامج',
    },
    'g0088eq9': {
      'en': 'العاب',
      'ar': 'العاب',
    },
  },
  // walet
  {
    'nq9f5u1r': {
      'en': 'محفظة الريال اليمني',
      'ar': 'محفظة الريال اليمني',
    },
    'am1y3rfq': {
      'en': 'محفظة الدولار',
      'ar': 'محفظة الدولار',
    },
  },
  // topup
  {
    '6xpivtey': {
      'en': 'تغذية المحفظة عبر',
      'ar': 'تغذية المحفظة عبر',
    },
    'mi47mo5h': {
      'en': 'التحويل البنكي',
      'ar': 'التحويل البنكي',
    },
    'j3zm0z0r': {
      'en': 'محفظة إلكترونية',
      'ar': 'محفظة إلكترونية',
    },
    'bj6r5yop': {
      'en': 'عملات رقمية (USDT)',
      'ar': 'عملات رقمية (USDT)',
    },
  },
  // search
  {
    '0lcu34b6': {
      'en': 'عمليات ',
      'ar': 'عمليات ',
    },
    'rsh19kyv': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
  },
  // searchtime
  {
    '49ce27ij': {
      'en': 'العمليات من تاريخ',
      'ar': 'العمليات من تاريخ',
    },
    'n6anobvi': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
  },
  // nofund
  {
    'u634rluq': {
      'en': 'جرب شيء اخر',
      'ar': 'جرب شيء اخر',
    },
    'y91e1ju2': {
      'en': 'لا توجد نتيجة ',
      'ar': 'لا توجد نتيجة ',
    },
  },
  // shurshahn
  {
    'wnwzi8bt': {
      'en': 'الإجمالي',
      'ar': 'الإجمالي',
    },
    '2iw8wz8u': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    '1a5d9twr': {
      'en': 'تعديل',
      'ar': 'تعديل',
    },
    '4z6ojw4u': {
      'en': 'نوع الشبكة\n',
      'ar': 'نوع الشبكة\n',
    },
    'da3mi1o2': {
      'en': 'اسم الشبكة\n',
      'ar': 'اسم الشبكة\n',
    },
    '4c8v45lo': {
      'en': 'اسم الباقة \n',
      'ar': 'اسم الباقة \n',
    },
    'qxkud8n6': {
      'en': 'رقم الهاتف\n',
      'ar': 'رقم الهاتف\n',
    },
    'b0za2tul': {
      'en': 'تأكــــيد العميلة',
      'ar': 'تأكــــيد العميلة',
    },
    'vxeckvrh': {
      'en': 'تأكــــيد العميلة',
      'ar': 'تأكــــيد العميلة',
    },
  },
  // searchgame
  {
    'o524w12i': {
      'en': 'نتائج البحث عن',
      'ar': 'نتائج البحث عن',
    },
  },
  // suretopup
  {
    '4746xbu4': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    't88zqx2j': {
      'en': 'تعديل',
      'ar': 'تعديل',
    },
    'aw1sg02v': {
      'en': 'اسم المستلم\n',
      'ar': 'اسم المستلم\n',
    },
    '3wd85mxt': {
      'en': 'رقم المستلم\n',
      'ar': 'رقم المستلم\n',
    },
    'de0mg6ix': {
      'en': 'رقم العملية\n',
      'ar': 'رقم العملية\n',
    },
    '7mpst78e': {
      'en': 'تاريخ الارسال\n',
      'ar': 'تاريخ الارسال\n',
    },
    'gao0yy7p': {
      'en': 'تأكــــيد العميلة',
      'ar': 'تأكــــيد العميلة',
    },
    '42aaau6s': {
      'en': 'تأكــــيد العميلة',
      'ar': 'تأكــــيد العميلة',
    },
  },
  // rewoard
  {
    'u2qh98u4': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
    'a3m3z4y1': {
      'en': 'خروج',
      'ar': 'خروج',
    },
    'yqtkkcn6': {
      'en': 'اسم المستلم\n',
      'ar': 'اسم المستلم\n',
    },
    'pi4n2zyc': {
      'en': 'رقم المستلم\n',
      'ar': 'رقم المستلم\n',
    },
    'i9aeb9t3': {
      'en': 'رقم العملية\n',
      'ar': 'رقم العملية\n',
    },
    'c1kdt3yi': {
      'en': 'تاريخ الارسال\n',
      'ar': 'تاريخ الارسال\n',
    },
    'ria19w2i': {
      'en': 'اقل مبلغ لسحب المكافئة الف ريال',
      'ar': 'اقل مبلغ لسحب المكافئة الف ريال',
    },
    'xxzhu33a': {
      'en': 'سحب المكافئة',
      'ar': 'سحب المكافئة',
    },
  },
  // searchrefrence
  {
    'zd5f40xa': {
      'en': 'عمليات ',
      'ar': 'عمليات ',
    },
    'jz6ihsjz': {
      'en': 'ر.ي',
      'ar': 'ر.ي',
    },
  },
  // games-appoutapi
  {
    'h0wkn910': {
      'en': 'status',
      'ar': 'الحالة',
    },
    '1cv5k0r0': {
      'en': 'RESULT',
      'ar': 'النتيجة',
    },
    'fyi90iok': {
      'en': 'BACK',
      'ar': 'رجوع',
    },
  },
  // Miscellaneous
  {
    '3xcyhsnv': {
      'en': 'Next',
      'ar': '',
    },
    'wdaunoqs': {
      'en': 'Email',
      'ar': '',
    },
    '2dwdc8yl': {
      'en': 'Full Name',
      'ar': '',
    },
    '9cp9tnq9': {
      'en': 'Male',
      'ar': '',
    },
    'r0k6dvu6': {
      'en': 'Female',
      'ar': '',
    },
    '3ndtzya4': {
      'en': 'Gender',
      'ar': '',
    },
    'swm6319t': {
      'en': 'Search for an item...',
      'ar': '',
    },
    'gpzu150f': {
      'en': 'Search',
      'ar': '',
    },
    'ip2a2o8v': {
      'en': 'All',
      'ar': '',
    },
    '95svkunb': {
      'en': 'Clothes',
      'ar': '',
    },
    'p3v8uoen': {
      'en': 'Popular',
      'ar': '',
    },
    '1iw4e130': {
      'en': 'Most Recent',
      'ar': '',
    },
    'dk7ex8cx': {
      'en': 'Reset',
      'ar': '',
    },
    'a5iqoo0f': {
      'en': 'Smoe text like: Very good product & fast delivery!',
      'ar': '',
    },
    'lkrp1j91': {
      'en': '\$10',
      'ar': '',
    },
    '6mrgpbz0': {
      'en': 'Invite',
      'ar': '',
    },
    'kvc2fy4j': {
      'en': 'Invited',
      'ar': '',
    },
    'zwg93n13': {
      'en': '2899 Summer Drive Taylor, PC 48180',
      'ar': '',
    },
    'b3knti0s': {
      'en': 'All',
      'ar': '',
    },
    'xvif1n69': {
      'en': 'Cloths',
      'ar': '',
    },
    '251gk4uv': {
      'en': 'Shoes',
      'ar': '',
    },
    'rh97ml0k': {
      'en': 'House',
      'ar': '',
    },
    'rtt0s3ia': {
      'en': 'Password',
      'ar': '',
    },
    'v3sxop9c': {
      'en': '111111',
      'ar': '',
    },
    'qx03qhyp': {
      'en': '',
      'ar': '',
    },
    'qpnabqqh': {
      'en': '',
      'ar': '',
    },
    'p22sdi5k': {
      'en': '',
      'ar': '',
    },
    'a3pkxcq3': {
      'en': 'الوصول الى جهات الإتصال',
      'ar': '',
    },
    'riktafbo': {
      'en': 'الاشعارات',
      'ar': '',
    },
    'd87k0ap6': {
      'en': '',
      'ar': '',
    },
    '5uwt6n9y': {
      'en': '',
      'ar': '',
    },
    'l46gqdxp': {
      'en': '',
      'ar': '',
    },
    'hxhmmu6e': {
      'en': '',
      'ar': '',
    },
    'ag0mlb7c': {
      'en': '',
      'ar': '',
    },
    'fcu9zsgb': {
      'en': '',
      'ar': '',
    },
    'mi1gwhj1': {
      'en': '',
      'ar': '',
    },
    'vhpv466y': {
      'en': '',
      'ar': '',
    },
    '0tfvavw5': {
      'en': '',
      'ar': '',
    },
    'umb47spv': {
      'en': '',
      'ar': '',
    },
    '1b5puc43': {
      'en': '',
      'ar': '',
    },
    'mqo0fjf7': {
      'en': '',
      'ar': '',
    },
    'pbruw4is': {
      'en': '',
      'ar': '',
    },
    '2ds938sx': {
      'en': '',
      'ar': '',
    },
    'f8wsmlub': {
      'en': '',
      'ar': '',
    },
    'aa27z1n2': {
      'en': '',
      'ar': '',
    },
    'rz28dduj': {
      'en': '',
      'ar': '',
    },
    'cq43nzjx': {
      'en': '',
      'ar': '',
    },
    'bpv17yg3': {
      'en': '',
      'ar': '',
    },
    'xw4eb2cb': {
      'en': '',
      'ar': '',
    },
    'h9ohlmo6': {
      'en': '',
      'ar': '',
    },
    'expiyj8r': {
      'en': '',
      'ar': '',
    },
    'mbakdgif': {
      'en': '',
      'ar': '',
    },
    '3ystj7r4': {
      'en': '',
      'ar': '',
    },
    'y65cdfga': {
      'en': '',
      'ar': '',
    },
  },
].reduce((a, b) => a..addAll(b));
