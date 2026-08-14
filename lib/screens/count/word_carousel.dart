import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../models/zikr_word.dart';
import '../../providers/zikr_provider.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_fonts.dart';

/// Swipeable carousel for switching the current zikr word. Swiping is the
/// primary interaction (forgiving, doesn't require looking closely);
/// tapping the content opens [onOpenPicker] for a direct jump to any word.
class WordCarousel extends ConsumerStatefulWidget {
  const WordCarousel({super.key, required this.onOpenPicker});

  final VoidCallback onOpenPicker;

  @override
  ConsumerState<WordCarousel> createState() => _WordCarouselState();
}

class _WordCarouselState extends ConsumerState<WordCarousel> {
  late final PageController _controller;

  int get _selectedIndex {
    final selectedId = ref.read(zikrProvider).selectedWordId;
    return kZikrWords.indexWhere((w) => w.id == selectedId).clamp(0, kZikrWords.length - 1);
  }

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: _selectedIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    ref.listen(zikrProvider.select((s) => s.selectedWordId), (previous, next) {
      final targetIndex = kZikrWords.indexWhere((w) => w.id == next);
      final currentPage = _controller.hasClients ? _controller.page?.round() : null;
      if (targetIndex >= 0 && currentPage != targetIndex) {
        _controller.animateToPage(targetIndex, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
      }
    });

    final activeIndex = ref.watch(zikrProvider.select((s) => kZikrWords.indexWhere((w) => w.id == s.selectedWordId)));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 150,
          child: PageView.builder(
            controller: _controller,
            itemCount: kZikrWords.length,
            onPageChanged: (index) {
              ref.read(zikrProvider.notifier).selectWord(kZikrWords[index].id);
            },
            itemBuilder: (context, index) {
              final word = kZikrWords[index];
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: widget.onOpenPicker,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        word.arabic,
                        style: AppFonts.arabicTextStyle(fontSize: 30, fontWeight: FontWeight.w600, color: AppColors.onSurface),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        word.name(l10n),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.primary),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        word.meaning(l10n),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.onSurfaceMuted),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(kZikrWords.length, (index) {
            final isActive = index == activeIndex;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: isActive ? 20 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive ? AppColors.primary : AppColors.outline,
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        ),
      ],
    );
  }
}
