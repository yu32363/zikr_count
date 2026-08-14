import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/app_settings.dart';
import 'providers.dart';

class SettingsNotifier extends Notifier<AppSettings> {
  @override
  AppSettings build() => ref.watch(prefsServiceProvider).loadSettings();

  void setHapticEnabled(bool enabled) {
    state = state.copyWith(hapticEnabled: enabled);
    _persist();
  }

  void setLocale(String? code) {
    state = state.copyWith(localeCode: code, clearLocale: code == null);
    _persist();
  }

  void _persist() => ref.read(prefsServiceProvider).saveSettings(state);
}

final settingsProvider = NotifierProvider<SettingsNotifier, AppSettings>(SettingsNotifier.new);

/// null = follow system locale (feeds MaterialApp.locale directly).
final currentLocaleProvider = Provider<Locale?>((ref) {
  final code = ref.watch(settingsProvider.select((s) => s.localeCode));
  return code == null ? null : Locale(code);
});
