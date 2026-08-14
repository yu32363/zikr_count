import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/generated/app_localizations.dart';
import '../providers/zikr_provider.dart';
import '../widgets/language_dropdown.dart';
import 'count/count_page.dart';
import 'count/reset_dialog.dart';
import 'count/settings_sheet.dart';
import 'count/support_dialog.dart';
import 'summary/summary_page.dart';

class RootShell extends ConsumerStatefulWidget {
  const RootShell({super.key});

  @override
  ConsumerState<RootShell> createState() => _RootShellState();
}

class _RootShellState extends ConsumerState<RootShell> with WidgetsBindingObserver {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.read(zikrProvider.notifier).checkDailyReset();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isCountTab = _selectedIndex == 0;

    return Scaffold(
      appBar: isCountTab
          ? AppBar(
              leadingWidth: 96,
              leading: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  IconButton(
                    icon: const Icon(Icons.settings_outlined),
                    tooltip: l10n.settingsButtonTooltip,
                    onPressed: () => SettingsSheet.show(context),
                  ),
                  IconButton(
                    icon: const Icon(Icons.restart_alt),
                    tooltip: l10n.resetButtonTooltip,
                    onPressed: () => ResetDialog.show(context),
                  ),
                ],
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.volunteer_activism_outlined),
                  tooltip: l10n.supportButtonTooltip,
                  onPressed: () => SupportDialog.show(context),
                ),
                const LanguageDropdown(),
              ],
            )
          : null,
      body: IndexedStack(index: _selectedIndex, children: const [CountPage(), SummaryPage()]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) => setState(() => _selectedIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.onetwothree_outlined),
            selectedIcon: const Icon(Icons.onetwothree),
            label: l10n.tabCount,
          ),
          NavigationDestination(
            icon: const Icon(Icons.bar_chart_outlined),
            selectedIcon: const Icon(Icons.bar_chart),
            label: l10n.tabSummary,
          ),
        ],
      ),
    );
  }
}
