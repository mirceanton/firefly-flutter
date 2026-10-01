import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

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
    final counterparty = counterpartyName(split);
    final title = isSplit ? transactionTitle(transaction) : counterparty;
    final description = split.description.trim();
    // A blank description falls back to the counterparty name at submit
    // time (Firefly's API rejects an empty one) — treat that case the same
    // as "no description" here rather than showing the title twice.
    final hasOwnDescription =
        description.isNotEmpty && description != counterparty;
    final subtitle = isSplit
        ? '${transaction.attributes.transactions.length} splits · $counterparty'
        : (hasOwnDescription ? description : null);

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
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle,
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
}
