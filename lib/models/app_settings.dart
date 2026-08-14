/// Persisted app-wide settings, independent of and never reset by the daily
/// count reset.
class AppSettings {
  final bool hapticEnabled;
  final String? localeCode;

  const AppSettings({this.hapticEnabled = false, this.localeCode});

  factory AppSettings.initial() => const AppSettings();

  AppSettings copyWith({bool? hapticEnabled, String? localeCode, bool clearLocale = false}) {
    return AppSettings(
      hapticEnabled: hapticEnabled ?? this.hapticEnabled,
      localeCode: clearLocale ? null : (localeCode ?? this.localeCode),
    );
  }

  factory AppSettings.fromJson(Map<String, dynamic> json) => AppSettings(
    hapticEnabled: json['hapticEnabled'] as bool? ?? false,
    localeCode: json['localeCode'] as String?,
  );

  Map<String, dynamic> toJson() => {'hapticEnabled': hapticEnabled, 'localeCode': localeCode};
}
