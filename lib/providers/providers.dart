import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../services/prefs_service.dart';

/// Must be overridden in [ProviderScope.overrides] in main.dart once
/// [PrefsService.create] has resolved — throwing here surfaces a clear
/// error if that wiring is ever missed.
final prefsServiceProvider = Provider<PrefsService>((ref) {
  throw UnimplementedError('prefsServiceProvider must be overridden in main.dart');
});
