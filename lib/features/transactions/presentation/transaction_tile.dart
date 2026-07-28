import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/utils/money.dart';
import '../domain/transaction_display.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});

  final TransactionRead transaction;

  @override
  Widget build(BuildContext context) {
    final split = primarySplit(transaction);
    final isSplit = isSplitTransaction(transaction);
    final amount = isSplit
        ? totalSignedAmount(transaction)
        : signedAmount(split);
    final money = Money(amount, split.currencyCode ?? '');
    final color = transactionColor(context, split);
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.15),
        foregroundColor: color,
        child: Icon(isSplit ? Icons.call_split : transactionIcon(split)),
      ),
      title: Text(
        transactionTitle(transaction),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        isSplit
            ? '${transaction.attributes.transactions.length} splits · ${_subtitle(split)}'
            : _subtitle(split),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        money.format(showSign: true),
        style: TextStyle(color: color, fontWeight: FontWeight.w600),
      ),
      onTap: () => context.push('/transactions/${transaction.id}'),
    );
  }

  String _subtitle(TransactionSplit split) {
    if (split.type == TransactionTypeProperty.transfer) {
      return '${split.sourceName ?? '?'} → ${split.destinationName ?? '?'}';
    }
    if (split.type == TransactionTypeProperty.withdrawal) {
      return split.destinationName ?? split.categoryName ?? 'Uncategorized';
    }
    return split.sourceName ?? split.categoryName ?? 'Uncategorized';
  }
}
