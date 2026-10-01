import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/firefly_colors.dart';
import '../domain/transaction_display.dart';
import 'transaction_tile.dart';

bool isSameLocalDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

/// Muted uppercase date-group label ("Today", "Yesterday", "July 24") for a
/// transaction split's date — shared between the transactions list and
/// account detail's transaction list so both group the same way.
String transactionDateHeaderLabel(DateTime date) {
  // Dart normalizes a parsed ISO date with a non-zero offset (what the API
  // returns) to UTC internally, so this must convert to local before
  // comparing against DateTime.now() or "today" drifts by the server's UTC
  // offset.
  final local = date.toLocal();
  final now = DateTime.now();
  if (isSameLocalDay(local, now)) return 'Today';
  final yesterday = now.subtract(const Duration(days: 1));
  if (isSameLocalDay(local, yesterday)) return 'Yesterday';
  return DateFormat.yMMMMd().format(local);
}

class DateSectionHeader extends StatelessWidget {
  const DateSectionHeader({super.key, required this.date, this.topGap = 12});

  final DateTime date;
  final double topGap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Padding(
      padding: EdgeInsets.fromLTRB(0, topGap, 0, 8),
      child: Text(
        transactionDateHeaderLabel(date).toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.6,
          color: colors.text.withValues(alpha: 0.55),
        ),
      ),
    );
  }
}

/// An eagerly-built column of [TransactionTile]s grouped under
/// [DateSectionHeader]s — a good fit for an already-fetched, bounded list
/// (e.g. Account detail's period-scoped transactions). The main
/// Transactions list has its own `ListView.builder`-based grouping instead,
/// since it needs lazy building for infinite scroll.
class DateGroupedTransactionList extends StatelessWidget {
  const DateGroupedTransactionList({super.key, required this.transactions});

  final List<TransactionRead> transactions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < transactions.length; i++) ...[
          if (i == 0 ||
              !isSameLocalDay(
                primarySplit(transactions[i]).date,
                primarySplit(transactions[i - 1]).date,
              ))
            DateSectionHeader(
              date: primarySplit(transactions[i]).date,
              topGap: i == 0 ? 0 : 12,
            ),
          TransactionTile(transaction: transactions[i]),
        ],
      ],
    );
  }
}
