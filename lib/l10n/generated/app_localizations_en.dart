// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Zikr Count';

  @override
  String get tabCount => 'Count';

  @override
  String get tabSummary => 'Summary';

  @override
  String get settingsButtonTooltip => 'Settings';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsHapticLabel => 'Haptic feedback on tap';

  @override
  String get labelSave => 'Save';

  @override
  String get labelClose => 'Close';

  @override
  String get labelCancel => 'Cancel';

  @override
  String get labelOk => 'OK';

  @override
  String get summaryDateLabel => 'Date';

  @override
  String get summarySavedConfirmation => 'Summary saved to gallery';

  @override
  String get summarySaveError =>
      'Could not save image. Please check gallery permission.';

  @override
  String get wordPickerTitle => 'Select Zikr';

  @override
  String get languageDropdownTooltip => 'Language';

  @override
  String countSemanticLabel(int count) {
    return 'Tap to count, current $count';
  }

  @override
  String get resetButtonTooltip => 'Reset counts';

  @override
  String get resetDialogTitle => 'Reset all counts?';

  @override
  String get resetDialogMessage =>
      'This will reset all zikr counts to 0 right now. Counts already reset automatically at the start of each new day, so you usually don\'t need to do this manually.';

  @override
  String get resetConfirmButton => 'Reset';

  @override
  String get supportButtonTooltip => 'Support the muslim developer (Yusuf)';

  @override
  String get supportDialogTitle => 'Support the muslim developer (Yusuf)';

  @override
  String get supportDialogMessage =>
      'If this app helps your ibadah, you can support the developer with Bitcoin:';

  @override
  String get supportCopyButton => 'Copy address';

  @override
  String get supportCopiedConfirmation => 'Address copied';

  @override
  String get name_subhanallah => 'Subhanallah';

  @override
  String get name_alhamdulillah => 'Alhamdulillah';

  @override
  String get name_la_ilaha_illallah => 'La ilaha illallah';

  @override
  String get name_allahu_akbar => 'Allahu Akbar';

  @override
  String get name_astaghfirullah => 'Astaghfirullah';

  @override
  String get meaning_subhanallah => 'Glory be to Allah';

  @override
  String get meaning_alhamdulillah => 'Praise be to Allah';

  @override
  String get meaning_la_ilaha_illallah => 'There is no god but Allah';

  @override
  String get meaning_allahu_akbar => 'Allah is the Greatest';

  @override
  String get meaning_astaghfirullah => 'I seek forgiveness from Allah';
}
