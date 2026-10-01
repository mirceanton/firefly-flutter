import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/accounts/presentation/account_form_dialog.dart';
import '../../features/budgets/presentation/budget_form_sheet.dart';
import '../../features/categories/presentation/category_form_sheet.dart';
import '../../features/tags/presentation/tag_form_sheet.dart';
import '../theme/design_tokens.dart';
import '../theme/firefly_colors.dart';

/// The raised nav-shell "Add" button opens this: a modal sheet offering the
/// four creation flows reachable from anywhere in the app.
Future<void> showNavAddSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    builder: (sheetContext) {
      final colors = sheetContext.colors;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _AddSheetRow(
                icon: Icons.swap_horiz,
                iconColor: colors.transfer,
                tintColor: colors.transferTint,
                label: 'New transaction',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  context.push('/transactions/new');
                },
              ),
              _AddSheetRow(
                icon: Icons.account_balance_wallet_outlined,
                iconColor: colors.accent,
                tintColor: colors.accent.withValues(alpha: 0.12),
                label: 'New account',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  showAccountFormDialog(context);
                },
              ),
              _AddSheetRow(
                icon: Icons.folder_outlined,
                iconColor: colors.income,
                tintColor: colors.incomeTint,
                label: 'New category',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  showCategoryFormSheet(context);
                },
              ),
              _AddSheetRow(
                icon: Icons.label_outline,
                iconColor: colors.expense,
                tintColor: colors.expenseTint,
                label: 'New tag',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  showTagFormSheet(context);
                },
              ),
              _AddSheetRow(
                icon: Icons.pie_chart_outline,
                iconColor: colors.accent2,
                tintColor: colors.accent2.withValues(alpha: 0.12),
                label: 'New budget',
                onTap: () {
                  Navigator.of(sheetContext).pop();
                  showBudgetFormSheet(context);
                },
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _AddSheetRow extends StatelessWidget {
  const _AddSheetRow({
    required this.icon,
    required this.iconColor,
    required this.tintColor,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final Color tintColor;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: tintColor,
                borderRadius: AppRadius.mediumBorder,
              ),
              child: Center(child: Icon(icon, color: iconColor, size: 20)),
            ),
            const SizedBox(width: AppSpacing.lg),
            Text(label, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}
