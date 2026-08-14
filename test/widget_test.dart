import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:zikr_count/app.dart';
import 'package:zikr_count/providers/providers.dart';
import 'package:zikr_count/services/prefs_service.dart';

void main() {
  setUp(() {
    // Widget tests have no real platform channel host; back
    // SharedPreferences with an in-memory store instead of hanging on a
    // channel call that will never respond.
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('RootShell shows both tabs and the count button starts at 0', (WidgetTester tester) async {
    final prefsService = await PrefsService.create();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [prefsServiceProvider.overrideWithValue(prefsService)],
        child: const ZikrApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.text('0'));
    await tester.pumpAndSettle();

    expect(find.text('1'), findsOneWidget);
  });
}
