import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/accounts/presentation/account_detail_screen.dart';
import '../../features/accounts/presentation/accounts_screen.dart';
import '../../features/budgets/presentation/budget_detail_screen.dart';
import '../../features/budgets/presentation/budgets_screen.dart';
import '../../features/dashboard/presentation/dashboard_screen.dart';
import '../../features/lock/presentation/lock_screen.dart';
import '../../features/organize/presentation/organize_item_detail_screen.dart';
import '../../features/organize/presentation/organize_screen.dart';
import '../../features/reports/presentation/reports_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/setup/presentation/setup_screen.dart';
import '../../features/transactions/presentation/transaction_detail_screen.dart';
import '../../features/transactions/presentation/transaction_edit_screen.dart';
import '../../features/transactions/presentation/transaction_form_screen.dart';
import '../../features/transactions/presentation/transactions_screen.dart';
import '../auth/app_lock_providers.dart';
import '../auth/auth_state.dart';
import '../widgets/adaptive_scaffold.dart';
import '../widgets/splash_screen.dart';

/// Bridges auth/app-lock state changes to go_router's `refreshListenable` so
/// the *same* GoRouter instance re-evaluates its redirect against whatever
/// the current location actually is. Building the router itself from a
/// `ref.watch(...)` (the previous approach) meant Riverpod reconstructed the
/// whole `GoRouter(...)` — routes, navigation history and all — on every
/// change, which resets it back to `initialLocation` rather than wherever
/// the user actually is. That silently broke the setup form: submitting
/// sends auth state through loading then error, so the router got rebuilt
/// twice per attempt, each time discarding the in-progress SetupScreen (and
/// whatever error it was about to show).
class _RouterRefreshListenable extends ChangeNotifier {
  _RouterRefreshListenable(Ref ref) {
    ref.listen(authNotifierProvider, (_, _) => notifyListeners());
    ref.listen(appLockEnabledProvider, (_, _) => notifyListeners());
    ref.listen(appUnlockedProvider, (_, _) => notifyListeners());
  }
}

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = _RouterRefreshListenable(ref);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: refresh,
    redirect: (context, state) {
      final loc = state.matchedLocation;
      final authState = ref.read(authNotifierProvider);
      return authState.when(
        data: (auth) {
          final authenticated = auth is Authenticated;
          if (!authenticated) return loc == '/setup' ? null : '/setup';

          final lockEnabledAsync = ref.read(appLockEnabledProvider);
          if (!lockEnabledAsync.hasValue) {
            // Still reading the app-lock preference — hold on splash
            // rather than risk a flash of real content before knowing
            // whether it needs to be gated.
            return loc == '/splash' ? null : '/splash';
          }
          if (lockEnabledAsync.value! && !ref.read(appUnlockedProvider)) {
            return loc == '/lock' ? null : '/lock';
          }
          if (loc == '/setup' || loc == '/splash' || loc == '/lock') {
            return '/dashboard';
          }
          return null;
        },
        // Not redirecting away from '/setup' while loading matters: a
        // connect attempt from the setup form sends the auth state through
        // this same loading state, and redirecting to '/splash' would
        // unmount SetupScreen mid-request — losing the error it's about to
        // set (its `if (!mounted)` guard would just drop it) and bouncing
        // back to a blank form with no explanation on failure.
        loading: () => (loc == '/splash' || loc == '/setup') ? null : '/splash',
        error: (_, _) => loc == '/setup' ? null : '/setup',
      );
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(path: '/setup', builder: (context, state) => const SetupScreen()),
      GoRoute(path: '/lock', builder: (context, state) => const LockScreen()),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AdaptiveScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/dashboard',
                builder: (context, state) => const DashboardScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/budgets',
                builder: (context, state) => const BudgetsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/organize',
                builder: (context, state) => const OrganizeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/reports',
                builder: (context, state) => const ReportsScreen(),
              ),
            ],
          ),
        ],
      ),
      // Not part of the shell — reachable via Dashboard's Accounts and
      // Recent Activity "View all" buttons, and no longer worth a bottom
      // nav slot of its own now that both exist (see Budgets, which took
      // its place: browsing every account and every transaction is one tap
      // from Dashboard either way).
      GoRoute(
        path: '/transactions',
        builder: (context, state) => const TransactionsScreen(),
      ),
      GoRoute(
        path: '/transactions/new',
        builder: (context, state) => TransactionFormScreen(
          preset: state.extra as TransactionFormPreset?,
        ),
      ),
      GoRoute(
        path: '/transactions/:id',
        builder: (context, state) =>
            TransactionDetailScreen(transactionId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/transactions/:id/edit',
        builder: (context, state) =>
            TransactionEditScreen(transactionId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/accounts',
        builder: (context, state) => const AccountsScreen(),
      ),
      GoRoute(
        path: '/accounts/:id',
        builder: (context, state) =>
            AccountDetailScreen(accountId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/budgets/:id',
        builder: (context, state) =>
            BudgetDetailScreen(budgetId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: '/organize/categories/:id',
        builder: (context, state) => OrganizeItemDetailScreen(
          type: OrganizeItemType.category,
          identifier: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/organize/tags/:tag',
        builder: (context, state) => OrganizeItemDetailScreen(
          type: OrganizeItemType.tag,
          identifier: state.pathParameters['tag']!,
        ),
      ),
      GoRoute(
        path: '/organize/uncategorized/:direction',
        builder: (context, state) => OrganizeItemDetailScreen(
          type: OrganizeItemType.uncategorized,
          identifier: state.pathParameters['direction']!,
        ),
      ),
    ],
  );
});
