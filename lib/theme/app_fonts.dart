import 'package:flutter/material.dart';

/// Maps the active UI locale to a bundled font family for the whole app's
/// [TextTheme]. Fonts are shipped as local assets (not fetched at runtime)
/// so the app works fully offline and needs no INTERNET permission.
///
/// Arabic script content (the zikr words themselves) is always rendered in
/// Tajawal regardless of the active locale — see [arabicTextStyle].
class AppFonts {
  AppFonts._();

  static TextTheme textThemeFor(Locale? locale, TextTheme base) {
    switch (locale?.languageCode) {
      case 'zh':
        return base.apply(fontFamily: 'NotoSansSC');
      case 'ru':
        return base.apply(fontFamily: 'NotoSans');
      case 'th':
      case 'en':
      case 'fr':
      case 'es':
      default:
        return base.apply(fontFamily: 'Prompt');
    }
  }

  /// Fixed style for the Arabic script of a zikr word — always Tajawal,
  /// independent of the active UI locale.
  static TextStyle arabicTextStyle({double? fontSize, FontWeight? fontWeight, Color? color}) {
    return TextStyle(fontFamily: 'Tajawal', fontSize: fontSize, fontWeight: fontWeight, color: color);
  }
}
