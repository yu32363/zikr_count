import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_settings.dart';
import '../models/zikr_state.dart';
import 'date_service.dart';

/// Owns all shared_preferences keys and JSON (de)serialization for the two
/// persisted blobs: counting state and settings. No raw JSON handling
/// should happen outside this class.
class PrefsService {
  PrefsService(this._prefs);

  static const _zikrStateKey = 'zikr_state_v1';
  static const _settingsKey = 'app_settings_v1';

  final SharedPreferences _prefs;

  static Future<PrefsService> create() async {
    final prefs = await SharedPreferences.getInstance();
    return PrefsService(prefs);
  }

  ZikrState loadZikrState() {
    final raw = _prefs.getString(_zikrStateKey);
    if (raw == null) return ZikrState.initial(DateService.todayKey());
    return ZikrState.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveZikrState(ZikrState state) {
    return _prefs.setString(_zikrStateKey, jsonEncode(state.toJson()));
  }

  AppSettings loadSettings() {
    final raw = _prefs.getString(_settingsKey);
    if (raw == null) return AppSettings.initial();
    return AppSettings.fromJson(jsonDecode(raw) as Map<String, dynamic>);
  }

  Future<void> saveSettings(AppSettings settings) {
    return _prefs.setString(_settingsKey, jsonEncode(settings.toJson()));
  }
}
