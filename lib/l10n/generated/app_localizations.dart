import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_th.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('ru'),
    Locale('th'),
    Locale('zh'),
  ];

  /// Application title
  ///
  /// In en, this message translates to:
  /// **'Zikr Count'**
  String get appTitle;

  /// Bottom navigation label for the counting page
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get tabCount;

  /// Bottom navigation label for the summary page
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get tabSummary;

  /// Tooltip for the settings icon button
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsButtonTooltip;

  /// Title of the settings sheet
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// Label for the haptic feedback toggle
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback on tap'**
  String get settingsHapticLabel;

  /// Generic Save button label
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get labelSave;

  /// Generic Close button label
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get labelClose;

  /// Generic Cancel button label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get labelCancel;

  /// Generic OK button label
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get labelOk;

  /// Label preceding the DD/MM/YYYY date on the summary page
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get summaryDateLabel;

  /// Snackbar shown after a successful gallery save
  ///
  /// In en, this message translates to:
  /// **'Summary saved to gallery'**
  String get summarySavedConfirmation;

  /// Snackbar shown when the gallery save fails or permission is denied
  ///
  /// In en, this message translates to:
  /// **'Could not save image. Please check gallery permission.'**
  String get summarySaveError;

  /// Title of the bottom sheet listing all zikr words
  ///
  /// In en, this message translates to:
  /// **'Select Zikr'**
  String get wordPickerTitle;

  /// Tooltip for the language dropdown
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageDropdownTooltip;

  /// Accessibility label for the big count button
  ///
  /// In en, this message translates to:
  /// **'Tap to count, current {count}'**
  String countSemanticLabel(int count);

  /// Tooltip for the manual reset icon button
  ///
  /// In en, this message translates to:
  /// **'Reset counts'**
  String get resetButtonTooltip;

  /// Title of the manual reset confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Reset all counts?'**
  String get resetDialogTitle;

  /// Message explaining the manual reset, noting the automatic daily reset
  ///
  /// In en, this message translates to:
  /// **'This will reset all zikr counts to 0 right now. Counts already reset automatically at the start of each new day, so you usually don\'t need to do this manually.'**
  String get resetDialogMessage;

  /// Button that confirms the manual reset
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetConfirmButton;

  /// Tooltip for the support/donate icon button
  ///
  /// In en, this message translates to:
  /// **'Support the muslim developer (Yusuf)'**
  String get supportButtonTooltip;

  /// Title of the support/donate dialog
  ///
  /// In en, this message translates to:
  /// **'Support the muslim developer (Yusuf)'**
  String get supportDialogTitle;

  /// Message shown in the support/donate dialog
  ///
  /// In en, this message translates to:
  /// **'If this app helps your ibadah, you can support the developer with Bitcoin:'**
  String get supportDialogMessage;

  /// Button to copy the BTC address to the clipboard
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get supportCopyButton;

  /// Snackbar shown after the BTC address is copied
  ///
  /// In en, this message translates to:
  /// **'Address copied'**
  String get supportCopiedConfirmation;

  /// Readable name/transliteration of Subhanallah in this language's script
  ///
  /// In en, this message translates to:
  /// **'Subhanallah'**
  String get name_subhanallah;

  /// Readable name/transliteration of Alhamdulillah in this language's script
  ///
  /// In en, this message translates to:
  /// **'Alhamdulillah'**
  String get name_alhamdulillah;

  /// Readable name/transliteration of La ilaha illallah in this language's script
  ///
  /// In en, this message translates to:
  /// **'La ilaha illallah'**
  String get name_la_ilaha_illallah;

  /// Readable name/transliteration of Allahu Akbar in this language's script
  ///
  /// In en, this message translates to:
  /// **'Allahu Akbar'**
  String get name_allahu_akbar;

  /// Readable name/transliteration of Astaghfirullah in this language's script
  ///
  /// In en, this message translates to:
  /// **'Astaghfirullah'**
  String get name_astaghfirullah;

  /// English meaning of Subhanallah
  ///
  /// In en, this message translates to:
  /// **'Glory be to Allah'**
  String get meaning_subhanallah;

  /// English meaning of Alhamdulillah
  ///
  /// In en, this message translates to:
  /// **'Praise be to Allah'**
  String get meaning_alhamdulillah;

  /// English meaning of La ilaha illallah
  ///
  /// In en, this message translates to:
  /// **'There is no god but Allah'**
  String get meaning_la_ilaha_illallah;

  /// English meaning of Allahu Akbar
  ///
  /// In en, this message translates to:
  /// **'Allah is the Greatest'**
  String get meaning_allahu_akbar;

  /// English meaning of Astaghfirullah
  ///
  /// In en, this message translates to:
  /// **'I seek forgiveness from Allah'**
  String get meaning_astaghfirullah;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'en',
    'es',
    'fr',
    'ru',
    'th',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'ru':
      return AppLocalizationsRu();
    case 'th':
      return AppLocalizationsTh();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
