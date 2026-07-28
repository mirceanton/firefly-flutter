import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/dashboard_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(assetAccountsProvider);
    final netWorth = ref.watch(netWorthByCurrencyProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'dashboard-add-transaction',
        onPressed: () => context.push('/transactions/new'),
        icon: const Icon(Icons.add),
        label: const Text('Add transaction'),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(assetAccountsProvider.future),
        child: AsyncValueView(
          value: accountsAsync,
          onRetry: () => ref.invalidate(assetAccountsProvider),
          data: (accounts) {
            if (accounts.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(child: Text('No asset accounts yet.')),
                ],
              );
            }
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _NetWorthCard(totals: netWorth),
                const SizedBox(height: 24),
                Text(
                  'Accounts',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                for (final account in accounts)
                  _AccountTile(account: account),
                const SizedBox(height: 80),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NetWorthCard extends StatelessWidget {
  const _NetWorthCard({required this.totals});

  final List<CurrencyTotal> totals;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Card(
      color: colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Net worth',
              style: TextStyle(color: colorScheme.onPrimaryContainer),
            ),
            const SizedBox(height: 8),
            if (totals.isEmpty)
              Text(
                '—',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onPrimaryContainer,
                ),
              )
            else
              Wrap(
                spacing: 16,
                runSpacing: 4,
                children: [
                  for (final total in totals)
                    Text(
                      Money(total.total, total.currencyCode).format(),
                      style: Theme.of(context).textTheme.headlineMedium
                          ?.copyWith(color: colorScheme.onPrimaryContainer),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _AccountTile extends StatelessWidget {
  const _AccountTile({required this.account});

  final AccountRead account;

  @override
  Widget build(BuildContext context) {
    final attrs = account.attributes;
    final balance = Money.parse(attrs.currentBalance, attrs.currencyCode);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(attrs.name),
        subtitle: attrs.accountRole != null
            ? Text(_roleLabel(attrs.accountRole!))
            : null,
        trailing: Text(
          balance.format(),
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: context.amountColor(balance.amount),
          ),
        ),
        onTap: () => context.push('/accounts/${account.id}'),
      ),
    );
  }

  String _roleLabel(AccountRoleProperty role) {
    if (role == AccountRoleProperty.defaultAsset) return 'Default account';
    if (role == AccountRoleProperty.savingAsset) return 'Savings';
    if (role == AccountRoleProperty.sharedAsset) return 'Shared';
    if (role == AccountRoleProperty.ccAsset) return 'Credit card';
    if (role == AccountRoleProperty.cashWalletAsset) return 'Cash wallet';
    return role.name;
  }
}
