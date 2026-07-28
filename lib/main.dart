import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/auth/auth_state.dart';
import 'core/offline/connectivity.dart';
import 'core/offline/offline_queue.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';

void main() {
  runApp(const ProviderScope(child: FireflyApp()));
}

class FireflyApp extends ConsumerWidget {
  const FireflyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    // Sync on reconnect, and once on (re)authentication — covers both "came
    // back online mid-session" and "app relaunched while already online
    // with items still queued from last time".
    ref.listen(connectivityStreamProvider, (previous, next) {
      final results = next.value;
      if (results == null || !isOnline(results)) return;
      if (ref.read(authNotifierProvider).value is! Authenticated) return;
      ref.read(offlineQueueProvider.notifier).syncAll();
    });
    ref.listen(authNotifierProvider, (previous, next) {
      if (next.value is Authenticated) {
        ref.read(offlineQueueProvider.notifier).syncAll();
      }
    });

    return MaterialApp.router(
      title: 'Firefly',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      routerConfig: router,
    );
  }
}
