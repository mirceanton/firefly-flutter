import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../organize/presentation/detail_scaffold.dart';
import '../application/budgets_providers.dart';
import 'budget_form_sheet.dart';

class BudgetDetailScreen extends ConsumerWidget {
  const BudgetDetailScreen({super.key, required this.budgetId});

  final String budgetId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetAsync = ref.watch(budgetByIdProvider(budgetId));
    final transactionsAsync = ref.watch(budgetTransactionsProvider(budgetId));
    final colors = context.colors;
    final budget = budgetAsync.value;

    return DetailScaffold(
      title: budget?.attributes.name ?? 'Budget',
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
      onEdit: budget == null
          ? null
          : () async {
              await showBudgetFormSheet(context, editing: budget);
              ref.invalidate(budgetByIdProvider(budgetId));
              ref.invalidate(budgetTransactionsProvider(budgetId));
            },
      onDelete: budget == null ? null : () => _delete(context, ref, budget),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    BudgetRead budget,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${budget.attributes.name}"?'),
        content: const Text(
          'Transactions using this budget will become unbudgeted. This cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await ref.read(budgetsApiProvider).deleteBudget(id: budget.id);
      ref.invalidate(budgetsProgressProvider);
      if (context.mounted) context.go('/budgets');
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}
