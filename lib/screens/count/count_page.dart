import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../providers/settings_provider.dart';
import '../../providers/zikr_provider.dart';
import 'count_button.dart';
import 'word_carousel.dart';
import 'word_picker_sheet.dart';

class CountPage extends ConsumerWidget {
  const CountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final zikrState = ref.watch(zikrProvider);
    final count = zikrState.countFor(zikrState.selectedWordId);
    final hapticEnabled = ref.watch(settingsProvider.select((s) => s.hapticEnabled));

    return SafeArea(
      child: Column(
        children: [
          Expanded(
            flex: 1,
            child: Center(
              child: SingleChildScrollView(
                child: WordCarousel(onOpenPicker: () => WordPickerSheet.show(context)),
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
              child: CountButton(
                count: count,
                semanticLabel: l10n.countSemanticLabel(count),
                onTap: () {
                  ref.read(zikrProvider.notifier).increment(zikrState.selectedWordId);
                  if (hapticEnabled) HapticFeedback.lightImpact();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
