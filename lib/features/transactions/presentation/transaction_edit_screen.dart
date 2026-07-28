import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/async_value_view.dart';
import '../application/transactions_providers.dart';
import 'transaction_form_screen.dart';

/// Fetches the transaction being edited (by id, so deep links and refreshes
/// work) and hands it to [TransactionFormScreen] once loaded.
class TransactionEditScreen extends ConsumerWidget {
  const TransactionEditScreen({super.key, required this.transactionId});

  final String transactionId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionAsync = ref.watch(transactionByIdProvider(transactionId));
    if (transactionAsync.hasValue) {
      return TransactionFormScreen(
        editingTransaction: transactionAsync.requireValue,
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('Edit transaction')),
      body: AsyncValueView(
        value: transactionAsync,
        onRetry: () => ref.invalidate(transactionByIdProvider(transactionId)),
        data: (transaction) => TransactionFormScreen(
          editingTransaction: transaction,
        ),
      ),
    );
  }
}
