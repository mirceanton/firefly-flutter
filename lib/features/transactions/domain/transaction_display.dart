import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/firefly_colors.dart';

/// Groups with more than one split use their first split for anything that
/// only makes sense to show once (icon, type, source/destination in list
/// tiles) — the full breakdown is in [TransactionDetailScreen].
TransactionSplit primarySplit(TransactionRead transaction) =>
    transaction.attributes.transactions.first;

bool isSplitTransaction(TransactionRead transaction) =>
    transaction.attributes.transactions.length > 1;

/// The name of the "other side" of a split — payee for a withdrawal, payer
/// for a deposit, or the source/destination flow for a transfer.
String counterpartyName(TransactionSplit split) {
  if (split.type == TransactionTypeProperty.transfer) {
    return '${split.sourceName ?? '?'} → ${split.destinationName ?? '?'}';
  }
  if (split.type == TransactionTypeProperty.withdrawal) {
    return split.destinationName ?? split.categoryName ?? 'Uncategorized';
  }
  return split.sourceName ?? split.categoryName ?? 'Uncategorized';
}

/// A split group's own title if it has one, else the (only, or first)
/// split's description — falling back to its counterparty name when the
/// description was left blank, since it's an optional field.
String transactionTitle(TransactionRead transaction) {
  final groupTitle = transaction.attributes.groupTitle;
  if (groupTitle != null && groupTitle.isNotEmpty) return groupTitle;
  final split = primarySplit(transaction);
  final description = split.description.trim();
  return description.isEmpty ? counterpartyName(split) : description;
}

/// Firefly reports withdrawal/deposit amounts as unsigned strings; sign is
/// implied by transaction type. This applies that sign for display.
double signedAmount(TransactionSplit split) {
  final amount = double.tryParse(split.amount) ?? 0;
  if (split.type == TransactionTypeProperty.withdrawal) return -amount.abs();
  if (split.type == TransactionTypeProperty.deposit) return amount.abs();
  return amount.abs();
}

/// Sum of every split's signed amount — the number a group's list tile
/// should show, not just its first split's amount.
double totalSignedAmount(TransactionRead transaction) => transaction
    .attributes
    .transactions
    .fold(0.0, (sum, split) => sum + signedAmount(split));

Color transactionColor(BuildContext context, TransactionSplit split) {
  final colors = context.colors;
  if (split.type == TransactionTypeProperty.withdrawal) return colors.expense;
  if (split.type == TransactionTypeProperty.deposit) return colors.income;
  if (split.type == TransactionTypeProperty.transfer) return colors.transfer;
  return colors.text;
}

IconData transactionIcon(TransactionSplit split) {
  if (split.type == TransactionTypeProperty.withdrawal) {
    return Icons.north_east;
  }
  if (split.type == TransactionTypeProperty.deposit) {
    return Icons.south_west;
  }
  if (split.type == TransactionTypeProperty.transfer) {
    return Icons.swap_horiz;
  }
  return Icons.receipt_long_outlined;
}
