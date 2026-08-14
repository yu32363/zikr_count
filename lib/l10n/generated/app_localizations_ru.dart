// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Счётчик зикра';

  @override
  String get tabCount => 'Счёт';

  @override
  String get tabSummary => 'Сводка';

  @override
  String get settingsButtonTooltip => 'Настройки';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsHapticLabel => 'Вибрация при нажатии';

  @override
  String get labelSave => 'Сохранить';

  @override
  String get labelClose => 'Закрыть';

  @override
  String get labelCancel => 'Отмена';

  @override
  String get labelOk => 'ОК';

  @override
  String get summaryDateLabel => 'Дата';

  @override
  String get summarySavedConfirmation => 'Сводка сохранена в галерею';

  @override
  String get summarySaveError =>
      'Не удалось сохранить изображение. Проверьте разрешение на доступ к галерее.';

  @override
  String get wordPickerTitle => 'Выбрать зикр';

  @override
  String get languageDropdownTooltip => 'Язык';

  @override
  String countSemanticLabel(int count) {
    return 'Нажмите для счёта, текущее значение $count';
  }

  @override
  String get resetButtonTooltip => 'Сбросить счётчики';

  @override
  String get resetDialogTitle => 'Сбросить все счётчики?';

  @override
  String get resetDialogMessage =>
      'Это немедленно сбросит все счётчики зикра до 0. Счётчики уже сбрасываются автоматически в начале каждого нового дня, поэтому обычно делать это вручную не нужно.';

  @override
  String get resetConfirmButton => 'Сбросить';

  @override
  String get supportButtonTooltip =>
      'Поддержать разработчика-мусульманина (Yusuf)';

  @override
  String get supportDialogTitle =>
      'Поддержать разработчика-мусульманина (Yusuf)';

  @override
  String get supportDialogMessage =>
      'Если это приложение помогает вам в ибаде, вы можете поддержать разработчика через Bitcoin:';

  @override
  String get supportCopyButton => 'Скопировать адрес';

  @override
  String get supportCopiedConfirmation => 'Адрес скопирован';

  @override
  String get name_subhanallah => 'Субхана́ллах';

  @override
  String get name_alhamdulillah => 'Альхамдули́ллях';

  @override
  String get name_la_ilaha_illallah => 'Ля иляха илля Ллах';

  @override
  String get name_allahu_akbar => 'Аллаху Акбар';

  @override
  String get name_astaghfirullah => 'Астагфируллах';

  @override
  String get meaning_subhanallah => 'Пречист Аллах';

  @override
  String get meaning_alhamdulillah => 'Хвала Аллаху';

  @override
  String get meaning_la_ilaha_illallah => 'Нет божества, кроме Аллаха';

  @override
  String get meaning_allahu_akbar => 'Аллах Велик';

  @override
  String get meaning_astaghfirullah => 'Прошу прощения у Аллаха';
}
