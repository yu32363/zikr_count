import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../models/zikr_word.dart';
import '../../providers/zikr_provider.dart';
import '../../services/date_service.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_fonts.dart';

/// Visual content captured as the saved summary image — kept self-contained
/// with an explicit background color since a [RepaintBoundary] capture
/// only includes exactly what's painted inside it.
class SummaryCard extends ConsumerWidget {
  const SummaryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final zikrState = ref.watch(zikrProvider);
    final dateStr = DateService.formatDisplayDate(DateTime.now());

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      color: AppColors.background,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l10n.appTitle, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            '${l10n.summaryDateLabel}: $dateStr',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceMuted),
          ),
          const SizedBox(height: 24),
          for (final word in kZikrWords) _SummaryRow(word: word, count: zikrState.countFor(word.id)),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.word, required this.count});

  final ZikrWord word;
  final int count;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(14)),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(word.name(l10n), style: Theme.of(context).textTheme.bodyLarge),
                Text(
                  word.arabic,
                  style: AppFonts.arabicTextStyle(fontSize: 16, color: AppColors.onSurfaceMuted),
                ),
              ],
            ),
          ),
          Text(
            '$count',
            style: Theme.of(
              context,
            ).textTheme.headlineSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
