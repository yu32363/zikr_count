import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../models/zikr_word.dart';
import '../../providers/zikr_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_fonts.dart';

class WordPickerSheet extends ConsumerWidget {
  const WordPickerSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet(context: context, showDragHandle: true, builder: (_) => const WordPickerSheet());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final zikrState = ref.watch(zikrProvider);

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(l10n.wordPickerTitle, style: Theme.of(context).textTheme.titleMedium),
            ),
          ),
          ...kZikrWords.map((word) {
            final isSelected = word.id == zikrState.selectedWordId;
            return ListTile(
              tileColor: isSelected ? AppColors.primaryContainer : null,
              title: Text(word.name(l10n), style: Theme.of(context).textTheme.bodyLarge),
              subtitle: Text(
                word.arabic,
                style: AppFonts.arabicTextStyle(fontSize: 16, color: AppColors.onSurfaceMuted),
              ),
              trailing: Text(
                '${zikrState.countFor(word.id)}',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
              ),
              onTap: () {
                ref.read(zikrProvider.notifier).selectWord(word.id);
                Navigator.of(context).pop();
              },
            );
          }),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
