import 'package:flutter/widgets.dart';

/// Supported UI locales: English (default) plus 5 other languages + Thai,
/// in display order for the language dropdown.
const List<Locale> kSupportedLocales = [
  Locale('en'),
  Locale('zh'),
  Locale('fr'),
  Locale('ru'),
  Locale('es'),
  Locale('th'),
];

const Map<String, String> kLocaleNativeNames = {
  'en': 'English',
  'zh': '中文',
  'fr': 'Français',
  'ru': 'Русский',
  'es': 'Español',
  'th': 'ไทย',
};

const String kSupportBtcAddress = '15tC8jF5FaX5R9YVhjHffUEXUAyBjNKFN4';
