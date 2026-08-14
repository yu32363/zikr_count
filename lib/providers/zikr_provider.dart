import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/zikr_state.dart';
import '../models/zikr_word.dart';
import '../services/date_service.dart';
import 'providers.dart';

class ZikrNotifier extends Notifier<ZikrState> {
  @override
  ZikrState build() {
    final prefs = ref.watch(prefsServiceProvider);
    final loaded = prefs.loadZikrState();
    final today = DateService.todayKey();
    if (loaded.lastActiveDate != today) {
      final reset = ZikrState.initial(today).copyWith(selectedWordId: loaded.selectedWordId);
      prefs.saveZikrState(reset);
      return reset;
    }
    return loaded;
  }

  /// Re-checked on every app resume (see RootShell) in case the app was
  /// left open across a calendar-day boundary. Any day change — forward,
  /// multi-day, or backward — triggers a reset (plain inequality, not a
  /// "+1 day" check).
  void checkDailyReset() {
    final today = DateService.todayKey();
    if (state.lastActiveDate == today) return;
    final reset = ZikrState.initial(today).copyWith(selectedWordId: state.selectedWordId);
    state = reset;
    _persist();
  }

  void increment(String wordId) {
    final current = state.countFor(wordId);
    final next = current >= kMaxCount ? 0 : current + 1;
    final counts = Map<String, int>.from(state.counts)..[wordId] = next;
    state = state.copyWith(counts: counts);
    _persist();
  }

  void selectWord(String wordId) {
    if (wordId == state.selectedWordId) return;
    state = state.copyWith(selectedWordId: wordId);
    _persist();
  }

  /// User-triggered reset of all counts, distinct from [checkDailyReset] —
  /// this is an explicit action from the reset confirmation dialog, not an
  /// automatic day-change check.
  void resetAllCounts() {
    final reset = ZikrState.initial(DateService.todayKey()).copyWith(selectedWordId: state.selectedWordId);
    state = reset;
    _persist();
  }

  void _persist() => ref.read(prefsServiceProvider).saveZikrState(state);
}

final zikrProvider = NotifierProvider<ZikrNotifier, ZikrState>(ZikrNotifier.new);

final selectedWordProvider = Provider<ZikrWord>((ref) {
  final id = ref.watch(zikrProvider.select((s) => s.selectedWordId));
  return zikrWordById(id);
});
