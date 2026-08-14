import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_dimens.dart';

/// The big tap target. Fills whatever space its parent gives it (see
/// CountPage's 50/50 split) — a plain rounded rectangle, not a near-circle,
/// so it stays easy to hit without looking closely regardless of how much
/// room the device screen leaves for it.
class CountButton extends StatelessWidget {
  const CountButton({super.key, required this.count, required this.onTap, required this.semanticLabel});

  final int count;
  final VoidCallback onTap;
  final String semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: AppColors.primaryContainer,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kButtonRadius)),
        elevation: 0,
        child: InkWell(
          borderRadius: BorderRadius.circular(kButtonRadius),
          onTap: onTap,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(kButtonRadius),
              border: Border.all(color: AppColors.primary.withValues(alpha: 0.55), width: 2),
            ),
            child: Text(
              '$count',
              style: Theme.of(
                context,
              ).textTheme.displayMedium?.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
            ),
          ),
        ),
      ),
    );
  }
}
