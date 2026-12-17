import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:le_mans_rollers_live_app/data/services/storage/shared_preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'config/app_config.dart';

void main() {
  /* Keep binding initialization and runApp in the same zone */
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      /* Capture Flutter framework errors */
      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        debugPrint('FlutterError caught: ${details.exceptionAsString()}');
        if (details.stack != null) debugPrint(details.stack.toString());
      };

      /* On the web, the address bar follows the screens opened above the ranking: the address of a team can be shared */
      GoRouter.optionURLReflectsImperativeAPIs = true;

      /* Initialize config from runtime + compile-time sources */
      await AppConfig.load();

      /* Loaded before the first frame, so that it uses the theme and the language chosen by the user */
      final sharedPreferences = await SharedPreferences.getInstance();

      runApp(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(sharedPreferences),
          ],

          /* Failed loads are retried by the live controllers at their own pace, not by Riverpod */
          retry: (retryCount, error) => null,
          child: const App(),
        ),
      );
    },
    (error, stack) {
      debugPrint('Uncaught zone error: $error');
      debugPrint(stack.toString());
    },
  );
}
