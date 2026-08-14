// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Contador de Dhikr';

  @override
  String get tabCount => 'Contar';

  @override
  String get tabSummary => 'Resumen';

  @override
  String get settingsButtonTooltip => 'Ajustes';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsHapticLabel => 'Vibración al tocar';

  @override
  String get labelSave => 'Guardar';

  @override
  String get labelClose => 'Cerrar';

  @override
  String get labelCancel => 'Cancelar';

  @override
  String get labelOk => 'Aceptar';

  @override
  String get summaryDateLabel => 'Fecha';

  @override
  String get summarySavedConfirmation => 'Resumen guardado en la galería';

  @override
  String get summarySaveError =>
      'No se pudo guardar la imagen. Comprueba el permiso de la galería.';

  @override
  String get wordPickerTitle => 'Elegir Dhikr';

  @override
  String get languageDropdownTooltip => 'Idioma';

  @override
  String countSemanticLabel(int count) {
    return 'Toca para contar, actual $count';
  }

  @override
  String get resetButtonTooltip => 'Restablecer contadores';

  @override
  String get resetDialogTitle => '¿Restablecer todos los contadores?';

  @override
  String get resetDialogMessage =>
      'Esto restablecerá inmediatamente todos los contadores de dhikr a 0. Los contadores ya se restablecen automáticamente al comienzo de cada nuevo día, así que normalmente no necesitas hacerlo manualmente.';

  @override
  String get resetConfirmButton => 'Restablecer';

  @override
  String get supportButtonTooltip => 'Apoyar al desarrollador musulmán (Yusuf)';

  @override
  String get supportDialogTitle => 'Apoyar al desarrollador musulmán (Yusuf)';

  @override
  String get supportDialogMessage =>
      'Si esta aplicación te ayuda en tu ibadah, puedes apoyar al desarrollador con Bitcoin:';

  @override
  String get supportCopyButton => 'Copiar dirección';

  @override
  String get supportCopiedConfirmation => 'Dirección copiada';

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
  String get meaning_subhanallah => 'Gloria a Alá';

  @override
  String get meaning_alhamdulillah => 'Alabado sea Alá';

  @override
  String get meaning_la_ilaha_illallah => 'No hay más dios que Alá';

  @override
  String get meaning_allahu_akbar => 'Alá es el más grande';

  @override
  String get meaning_astaghfirullah => 'Pido perdón a Alá';
}
