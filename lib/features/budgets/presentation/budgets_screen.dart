import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/date_period.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/section_kicker.dart';
import '../application/budgets_providers.dart';
import '../domain/budget_progress.dart';

class BudgetsScreen extends ConsumerWidget {
  const BudgetsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final budgetsAsync = ref.watch(budgetsProgressProvider);

    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => ref.refresh(budgetsProgressProvider.future),
          child: AsyncValueView(
            value: budgetsAsync,
            onRetry: () => ref.invalidate(budgetsProgressProvider),
            data: (budgets) {
              return ListView(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.xxl,
                ),
                children: [
                  SectionKicker(
                    'Budgets',
                    subtitle: formatDateRangeLabel(
                      DatePeriod.monthToDate.range(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (budgets.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(
                        child: Text(
                          'No budgets yet — create one in Firefly to see it here.',
                        ),
                      ),
                    )
                  else
                    for (final budget in budgets) ...[
                      _BudgetRow(budget: budget),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BudgetRow extends StatelessWidget {
  const _BudgetRow({required this.budget});

  final BudgetProgress budget;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final spent = Money(budget.spent, budget.currencyCode);
    final barColor = !budget.hasLimit
        ? colors.accent
        : budget.isOverLimit
        ? colors.expense
        : budget.fraction >= 0.8
        ? colors.processYellow
        : colors.accent;

    return Material(
      color: colors.surface,
      borderRadius: AppRadius.mediumBorder,
      child: InkWell(
        borderRadius: AppRadius.mediumBorder,
        onTap: () => context.push('/budgets/${budget.id}'),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      budget.name,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    budget.hasLimit
                        ? '${spent.format()} / ${Money(budget.limit!, budget.currencyCode).format()}'
                        : spent.format(),
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: budget.isOverLimit ? colors.expense : colors.text,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
              if (budget.hasLimit) ...[
                const SizedBox(height: AppSpacing.sm),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: budget.fraction,
                    minHeight: 6,
                    backgroundColor: colors.surface2,
                    color: barColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
