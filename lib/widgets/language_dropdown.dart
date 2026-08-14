import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../constants.dart';
import '../l10n/generated/app_localizations.dart';
import '../providers/settings_provider.dart';

class LanguageDropdown extends ConsumerWidget {
  const LanguageDropdown({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentCode = ref.watch(settingsProvider.select((s) => s.localeCode)) ?? Localizations.localeOf(context).languageCode;

    return PopupMenuButton<String>(
      tooltip: l10n.languageDropdownTooltip,
      icon: const Icon(Icons.language),
      onSelected: (code) => ref.read(settingsProvider.notifier).setLocale(code),
      itemBuilder: (context) => [
        for (final locale in kSupportedLocales)
          CheckedPopupMenuItem(
            value: locale.languageCode,
            checked: locale.languageCode == currentCode,
            child: Text(kLocaleNativeNames[locale.languageCode] ?? locale.languageCode),
          ),
      ],
    );
  }
}
