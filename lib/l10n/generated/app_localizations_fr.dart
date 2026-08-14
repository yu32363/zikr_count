// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Compteur de Dhikr';

  @override
  String get tabCount => 'Compter';

  @override
  String get tabSummary => 'Résumé';

  @override
  String get settingsButtonTooltip => 'Paramètres';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsHapticLabel => 'Retour haptique au toucher';

  @override
  String get labelSave => 'Enregistrer';

  @override
  String get labelClose => 'Fermer';

  @override
  String get labelCancel => 'Annuler';

  @override
  String get labelOk => 'OK';

  @override
  String get summaryDateLabel => 'Date';

  @override
  String get summarySavedConfirmation => 'Résumé enregistré dans la galerie';

  @override
  String get summarySaveError =>
      'Impossible d\'enregistrer l\'image. Vérifiez l\'autorisation d\'accès à la galerie.';

  @override
  String get wordPickerTitle => 'Choisir le Dhikr';

  @override
  String get languageDropdownTooltip => 'Langue';

  @override
  String countSemanticLabel(int count) {
    return 'Touchez pour compter, actuellement $count';
  }

  @override
  String get resetButtonTooltip => 'Réinitialiser les compteurs';

  @override
  String get resetDialogTitle => 'Réinitialiser tous les compteurs ?';

  @override
  String get resetDialogMessage =>
      'Cela réinitialisera immédiatement tous les compteurs de dhikr à 0. Les compteurs se réinitialisent déjà automatiquement au début de chaque nouveau jour, donc vous n\'avez généralement pas besoin de le faire manuellement.';

  @override
  String get resetConfirmButton => 'Réinitialiser';

  @override
  String get supportButtonTooltip => 'Soutenir le développeur musulman (Yusuf)';

  @override
  String get supportDialogTitle => 'Soutenir le développeur musulman (Yusuf)';

  @override
  String get supportDialogMessage =>
      'Si cette application vous aide dans votre ibadah, vous pouvez soutenir le développeur en Bitcoin :';

  @override
  String get supportCopyButton => 'Copier l\'adresse';

  @override
  String get supportCopiedConfirmation => 'Adresse copiée';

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
  String get meaning_subhanallah => 'Gloire à Allah';

  @override
  String get meaning_alhamdulillah => 'Louange à Allah';

  @override
  String get meaning_la_ilaha_illallah => 'Il n\'y a de dieu qu\'Allah';

  @override
  String get meaning_allahu_akbar => 'Allah est le plus grand';

  @override
  String get meaning_astaghfirullah => 'Je demande pardon à Allah';
}
