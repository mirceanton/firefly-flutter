import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/auth/app_lock_providers.dart';
import 'core/auth/auth_state.dart';
import 'core/native/notification_capture.dart';
import 'core/offline/connectivity.dart';
import 'core/offline/offline_queue.dart';
import 'core/providers/ledger_revision_provider.dart';
import 'core/router/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/lock/presentation/lock_screen.dart';
import 'features/notifications/application/capture_background.dart';
import 'features/notifications/application/notification_review_providers.dart';

void main() {
  runApp(const ProviderScope(child: FireflyApp()));
}

/// Entrypoint for the native, UI-less `CaptureEngine` (android/.../
/// CaptureEngine.kt), which runs notification-capture work while the app
/// isn't open. Has to live in this library: that's where the engine looks
/// it up by name.
@pragma('vm:entry-point')
Future<void> captureBackgroundMain() => runCaptureBackground();

class FireflyApp extends ConsumerStatefulWidget {
  const FireflyApp({super.key});

  @override
  ConsumerState<FireflyApp> createState() => _FireflyAppState();
}

class _FireflyAppState extends ConsumerState<FireflyApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    listenForCaptureEvents(
      onCapturesChanged: ({required saved}) {
        ref.read(notificationCandidatesProvider.notifier).refresh();
        if (saved) {
          // A notification's "Save" button stored (or offline-queued) a
          // transaction from the background engine, behind this one's back.
          ref.invalidate(offlineQueueProvider);
          ref.read(ledgerRevisionProvider.notifier).bump();
        }
      },
      onOpenRequested: () =>
          ref.read(captureOpenSignalProvider.notifier).bump(),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Re-lock on every return to the background, not just cold start —
  // otherwise "app lock" would only ever challenge once per process
  // lifetime, which can span days. Only matters once actually unlocked
  // (nothing to re-lock before then) and while lock is enabled at all.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Anything captured while backgrounded should be in the pending count
    // the moment the app is back.
    if (state == AppLifecycleState.resumed && notificationCaptureSupported) {
      ref.read(notificationCandidatesProvider.notifier).refresh();
    }
    if (state != AppLifecycleState.paused) return;
    if (ref.read(appLockEnabledProvider).value != true) return;
    ref.read(appUnlockedProvider.notifier).lock();
  }

  @override
  Widget build(BuildContext context) {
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
      // Drawn as an overlay rather than a routed screen so that whatever
      // was on screen when the app got backgrounded — e.g. a
      // partially-filled transaction form — stays mounted underneath and
      // is still there once unlocked, instead of being torn down and
      // rebuilt from scratch by a route change.
      builder: (context, child) {
        final authenticated =
            ref.watch(authNotifierProvider).value is Authenticated;
        final lockEnabled = ref.watch(appLockEnabledProvider).value ?? false;
        final unlocked = ref.watch(appUnlockedProvider);
        final locked = authenticated && lockEnabled && !unlocked;
        return Stack(children: [?child, if (locked) const LockScreen()]);
      },
    );
  }
}
