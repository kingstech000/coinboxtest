import 'package:coinboxtest/core/router/route_constants.dart';
import 'package:coinboxtest/screen/converter_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../../main.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: navigatorKey,
    debugLogDiagnostics: true,
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: currencyConverterScreen,
        builder: (context, state) => CurrencyConverterScreen(),
      ),
    ],
    // Add error handler to catch navigation errors
    errorBuilder: (context, state) {
      debugPrint('Navigation error: ${state.error}');
      return Scaffold(); // Fallback to welcome screen on error
    },
  );
});
