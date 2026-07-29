import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/firefly_colors.dart';
import '../../organize/presentation/detail_scaffold.dart';
import '../application/budgets_providers.dart';

class BudgetDetailScreen extends ConsumerWidget {
  const BudgetDetailScreen({super.key, required this.budgetId});

  final String budgetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetAsync = ref.watch(budgetByIdProvider(budgetId));
    final transactionsAsync = ref.watch(budgetTransactionsProvider(budgetId));
    final colors = context.colors;

    return DetailScaffold(
      title: budgetAsync.value?.attributes.name ?? 'Budget',
      iconType: AttachableType.budget,
      iconModelId: budgetId,
      iconFallback: Icons.account_balance_wallet_outlined,
      iconTint: colors.accent,
      iconTintBg: colors.accent.withValues(alpha: 0.12),
      transactionsAsync: transactionsAsync,
      matches: (split) => split.budgetId == budgetId,
      emptyLabel: 'No transactions for this budget in this period.',
      onRefresh: () async {
        ref.invalidate(budgetByIdProvider(budgetId));
        ref.invalidate(budgetTransactionsProvider(budgetId));
      },
      onEdit: null,
      onDelete: null,
    );
  }
}
