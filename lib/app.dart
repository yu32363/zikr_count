import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'l10n/generated/app_localizations.dart';
import 'providers/settings_provider.dart';
import 'screens/root_shell.dart';
import 'theme/app_theme.dart';

class ZikrApp extends ConsumerWidget {
  const ZikrApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(currentLocaleProvider);

    return MaterialApp(
      title: 'Zikr Count',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildDark(locale),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: locale,
      home: const RootShell(),
    );
  }
}
