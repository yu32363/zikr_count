import 'zikr_word.dart';

const int kMaxCount = 99999;

/// Persisted counting state: per-word counts, the currently selected word,
/// and the last local calendar day the app was active (drives the daily
/// auto-reset).
class ZikrState {
  final Map<String, int> counts;
  final String selectedWordId;
  final String lastActiveDate;

  const ZikrState({required this.counts, required this.selectedWordId, required this.lastActiveDate});

  factory ZikrState.initial(String todayKey) => ZikrState(
    counts: {for (final w in kZikrWords) w.id: 0},
    selectedWordId: kZikrWords.first.id,
    lastActiveDate: todayKey,
  );

  int countFor(String wordId) => counts[wordId] ?? 0;

  ZikrState copyWith({Map<String, int>? counts, String? selectedWordId, String? lastActiveDate}) {
    return ZikrState(
      counts: counts ?? this.counts,
      selectedWordId: selectedWordId ?? this.selectedWordId,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
    );
  }

  factory ZikrState.fromJson(Map<String, dynamic> json) {
    final rawCounts = (json['counts'] as Map?)?.cast<String, dynamic>() ?? const {};
    return ZikrState(
      counts: {
        for (final w in kZikrWords) w.id: (rawCounts[w.id] as num?)?.toInt() ?? 0,
      },
      selectedWordId: json['selectedWordId'] as String? ?? kZikrWords.first.id,
      lastActiveDate: json['lastActiveDate'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'counts': counts,
    'selectedWordId': selectedWordId,
    'lastActiveDate': lastActiveDate,
  };
}
