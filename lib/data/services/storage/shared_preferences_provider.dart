import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provides the storage of the device, loaded once before the application starts.
///
/// Reading the settings synchronously lets the first frame use the right theme and language,
/// instead of flashing the default ones.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main()',
  );
});
