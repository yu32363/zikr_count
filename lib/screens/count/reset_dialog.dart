import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/generated/app_localizations.dart';
import '../../providers/zikr_provider.dart';

class ResetDialog extends ConsumerWidget {
  const ResetDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog(context: context, builder: (_) => const ResetDialog());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.resetDialogTitle),
      content: Text(l10n.resetDialogMessage),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.labelCancel)),
        FilledButton(
          onPressed: () {
            ref.read(zikrProvider.notifier).resetAllCounts();
            Navigator.of(context).pop();
          },
          child: Text(l10n.resetConfirmButton),
        ),
      ],
    );
  }
}
