import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Bumped whenever a transaction is stored, updated, or deleted — including
/// offline-queue syncs. Every provider whose data derives from the
/// transaction ledger (account balances, dashboard/report summaries,
/// per-category/tag/account transaction lists) watches this so it refetches
/// automatically on the next build instead of holding onto whatever it
/// fetched before the mutation, which otherwise only clears once the user
/// manually pulls to refresh that specific screen.
final ledgerRevisionProvider = NotifierProvider<LedgerRevisionNotifier, int>(
  LedgerRevisionNotifier.new,
);

class LedgerRevisionNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void bump() => state++;
}
