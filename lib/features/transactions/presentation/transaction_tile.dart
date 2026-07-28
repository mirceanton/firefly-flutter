import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../domain/transaction_display.dart';

class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});

  final TransactionRead transaction;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final split = primarySplit(transaction);
    final isSplit = isSplitTransaction(transaction);
    final amount = isSplit
        ? totalSignedAmount(transaction)
        : signedAmount(split);
    final money = Money(amount, split.currencyCode ?? '');
    final color = transactionColor(context, split);
    final tint = _tintFor(colors, split);

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Material(
        color: colors.surface,
        borderRadius: AppRadius.mediumBorder,
        child: InkWell(
          borderRadius: AppRadius.mediumBorder,
          onTap: () => context.push('/transactions/${transaction.id}'),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: tint,
                    borderRadius: AppRadius.mediumBorder,
                  ),
                  child: Icon(
                    isSplit ? Icons.call_split : transactionIcon(split),
                    color: color,
                    size: 18,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        transactionTitle(transaction),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      Text(
                        isSplit
                            ? '${transaction.attributes.transactions.length} splits · ${_subtitle(split)}'
                            : _subtitle(split),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  money.format(showSign: true),
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.w600,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _tintFor(FireflyColors colors, TransactionSplit split) {
    if (split.type == TransactionTypeProperty.withdrawal) {
      return colors.expenseTint;
    }
    if (split.type == TransactionTypeProperty.deposit) return colors.incomeTint;
    if (split.type == TransactionTypeProperty.transfer) {
      return colors.transferTint;
    }
    return colors.surface2;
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
