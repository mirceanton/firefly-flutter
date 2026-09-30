import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/app_segmented_control.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/account_providers.dart';
import '../domain/account_display.dart';

/// The dashboard's "View all" for Accounts — every account, switchable
/// between Asset / Expense / Revenue rather than showing just the asset
/// accounts the dashboard curates.
class AccountsScreen extends ConsumerStatefulWidget {
  const AccountsScreen({super.key});

  @override
  ConsumerState<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends ConsumerState<AccountsScreen> {
  AccountTypeFilter _type = AccountTypeFilter.asset;

  String get _typeNoun {
    if (_type == AccountTypeFilter.expense) return 'expense';
    if (_type == AccountTypeFilter.revenue) return 'revenue';
    return 'asset';
  }

  @override
  Widget build(BuildContext context) {
    final accountsAsync = ref.watch(accountsByTypeProvider(_type));

    return Scaffold(
      appBar: AppBar(title: const Text('Accounts')),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: AppSegmentedControl<AccountTypeFilter>(
                selected: _type,
                segments: const [
                  AppSegment(value: AccountTypeFilter.asset, label: 'Asset'),
                  AppSegment(
                    value: AccountTypeFilter.expense,
                    label: 'Expense',
                  ),
                  AppSegment(
                    value: AccountTypeFilter.revenue,
                    label: 'Revenue',
                  ),
                ],
                onChanged: (type) => setState(() => _type = type),
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () =>
                    ref.refresh(accountsByTypeProvider(_type).future),
                child: AsyncValueView(
                  value: accountsAsync,
                  onRetry: () => ref.invalidate(accountsByTypeProvider(_type)),
                  data: (accounts) {
                    if (accounts.isEmpty) {
                      return ListView(
                        children: [
                          const SizedBox(height: 120),
                          Center(child: Text('No $_typeNoun accounts.')),
                        ],
                      );
                    }
                    return ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.lg,
                        AppSpacing.sm,
                        AppSpacing.lg,
                        AppSpacing.xxl,
                      ),
                      itemCount: accounts.length,
                      separatorBuilder: (context, index) =>
                          const SizedBox(height: AppSpacing.sm),
                      itemBuilder: (context, index) =>
                          _AccountRow(account: accounts[index]),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  const _AccountRow({required this.account});

  final AccountRead account;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final attrs = account.attributes;
    final balance = Money.parse(attrs.currentBalance, attrs.currencyCode);
    final isNegative = balance.amount < 0;

    return Material(
      color: colors.surface,
      borderRadius: AppRadius.mediumBorder,
      child: InkWell(
        borderRadius: AppRadius.mediumBorder,
        onTap: () => context.push('/accounts/${account.id}'),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      attrs.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (attrs.accountRole != null)
                      Text(
                        accountRoleLabel(attrs.accountRole!),
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
              ),
              Text(
                balance.format(),
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFeatures: const [FontFeature.tabularFigures()],
                  color: isNegative ? colors.expense : colors.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
