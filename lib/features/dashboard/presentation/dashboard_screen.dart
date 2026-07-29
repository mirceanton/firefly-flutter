import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/section_kicker.dart';
import '../../transactions/presentation/transaction_form_screen.dart';
import '../../transactions/presentation/transaction_tile.dart';
import '../application/dashboard_providers.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(assetAccountsProvider);
    final isWide = MediaQuery.sizeOf(context).width >= 840;

    return Scaffold(
      appBar: isWide
          ? null
          : AppBar(
              actions: [
                IconButton(
                  tooltip: 'Settings',
                  onPressed: () => context.push('/settings'),
                  icon: const Icon(Icons.settings_outlined),
                ),
              ],
            ),
      body: RefreshIndicator(
        onRefresh: () => Future.wait([
          ref.refresh(assetAccountsProvider.future),
          ref.refresh(dashboardExpenseTotalProvider.future),
          ref.refresh(dashboardIncomeTotalProvider.future),
          ref.refresh(dashboardSavingsTotalProvider.future),
          ref.refresh(recentTransactionsProvider.future),
        ]),
        child: AsyncValueView(
          value: accountsAsync,
          onRetry: () => ref.invalidate(assetAccountsProvider),
          data: (accounts) {
            return ListView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.sm,
                AppSpacing.lg,
                AppSpacing.xxl,
              ),
              children: [
                const _SpendHero(),
                const SizedBox(height: AppSpacing.xxl),
                const SectionKicker('Accounts'),
                const SizedBox(height: AppSpacing.md),
                if (accounts.isEmpty)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Center(child: Text('No asset accounts yet.')),
                  )
                else
                  for (final account in accounts)
                    _SwipeableAccountRow(account: account),
                const SizedBox(height: AppSpacing.xl),
                SectionKicker(
                  'Recent activity',
                  trailing: TextButton(
                    onPressed: () => context.go('/transactions'),
                    child: const Text('View all'),
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                const _RecentActivity(),
              ],
            );
          },
        ),
      ),
    );
  }
}

enum _HeroPage { spend, income, investments }

class _SpendHero extends ConsumerStatefulWidget {
  const _SpendHero();

  @override
  ConsumerState<_SpendHero> createState() => _SpendHeroState();
}

class _SpendHeroState extends ConsumerState<_SpendHero> {
  final _controller = PageController();
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final periodLabel =
        ref.watch(dashboardSettingsProvider).value?.period.label ?? '';
    return Column(
      children: [
        Text(
          periodLabel,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: colors.text.withValues(alpha: 0.55),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 100,
          child: PageView(
            controller: _controller,
            onPageChanged: (page) => setState(() => _page = page),
            children: const [
              _HeroPageView(page: _HeroPage.spend),
              _HeroPageView(page: _HeroPage.income),
              _HeroPageView(page: _HeroPage.investments),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var i = 0; i < 3; i++)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: i == _page
                      ? colors.accent
                      : colors.text.withValues(alpha: 0.2),
                  borderRadius: AppRadius.smallBorder,
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _HeroPageView extends ConsumerWidget {
  const _HeroPageView({required this.page});

  final _HeroPage page;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final settingsAsync = ref.watch(dashboardSettingsProvider);

    switch (page) {
      case _HeroPage.spend:
        return _AmountPage(
          kicker: 'EXPENSES',
          color: colors.expense,
          totalsAsync: ref.watch(dashboardExpenseTotalProvider),
        );
      case _HeroPage.income:
        return _AmountPage(
          kicker: 'INCOME',
          color: colors.income,
          totalsAsync: ref.watch(dashboardIncomeTotalProvider),
        );
      case _HeroPage.investments:
        final settings = settingsAsync.value;
        final needsFilterValue =
            settings != null &&
            settings.savingsSourceType != SavingsSourceType.accounts &&
            (settings.savingsFilterValue == null ||
                settings.savingsFilterValue!.isEmpty);
        if (needsFilterValue) {
          return const _SavingsNotConfiguredPage();
        }
        return _AmountPage(
          kicker: 'SAVINGS',
          color: colors.transfer,
          totalsAsync: ref.watch(dashboardSavingsTotalProvider),
          // Unlike Expenses/Income (always non-negative sums), the accounts
          // balance-delta mode can be genuinely negative — money pulled back
          // out of savings — and that sign matters, so show it explicitly.
          showSign: true,
        );
    }
  }
}

class _AmountPage extends StatelessWidget {
  const _AmountPage({
    required this.kicker,
    required this.color,
    required this.totalsAsync,
    this.showSign = false,
  });

  final String kicker;
  final Color color;
  final AsyncValue<List<CurrencyTotal>> totalsAsync;
  final bool showSign;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          kicker,
          style: Theme.of(context).textTheme.labelLarge,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSpacing.xs),
        totalsAsync.when(
          data: (totals) {
            if (totals.isEmpty) {
              return Text(
                '—',
                style: Theme.of(
                  context,
                ).textTheme.displayMedium?.copyWith(color: color),
              );
            }
            return Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.lg,
              children: [
                for (final total in totals)
                  Text(
                    Money(
                      total.total,
                      total.currencyCode,
                    ).format(showSign: showSign),
                    style: Theme.of(
                      context,
                    ).textTheme.displayMedium?.copyWith(color: color),
                  ),
              ],
            );
          },
          loading: () => SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: color),
          ),
          error: (_, _) => Text(
            '—',
            style: Theme.of(
              context,
            ).textTheme.displayMedium?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

class _SavingsNotConfiguredPage extends StatelessWidget {
  const _SavingsNotConfiguredPage();

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('SAVINGS', style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: AppSpacing.xs),
        GestureDetector(
          onTap: () => context.push('/settings'),
          child: Text(
            'Pick a category or tag in Settings',
            style: TextStyle(color: colors.accent, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _RecentActivity extends ConsumerWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentAsync = ref.watch(recentTransactionsProvider);
    return AsyncValueView(
      value: recentAsync,
      onRetry: () => ref.invalidate(recentTransactionsProvider),
      data: (transactions) {
        if (transactions.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('No transactions yet.'),
          );
        }
        return Column(
          children: [
            for (final transaction in transactions)
              TransactionTile(transaction: transaction),
          ],
        );
      },
    );
  }
}

class _SwipeableAccountRow extends StatefulWidget {
  const _SwipeableAccountRow({required this.account});

  final AccountRead account;

  @override
  State<_SwipeableAccountRow> createState() => _SwipeableAccountRowState();
}

class _SwipeableAccountRowState extends State<_SwipeableAccountRow> {
  static const _maxDrag = 96.0;
  static const _threshold = 64.0;

  double _dragExtent = 0;
  bool _dragging = false;

  void _onDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragging = true;
      _dragExtent = (_dragExtent + details.delta.dx).clamp(-_maxDrag, _maxDrag);
    });
  }

  void _onDragEnd(DragEndDetails details) {
    final extent = _dragExtent;
    setState(() {
      _dragging = false;
      _dragExtent = 0;
    });
    if (extent <= -_threshold) {
      _openQuickAdd(TransactionTypeProperty.withdrawal, locked: true);
    } else if (extent >= _threshold) {
      _openQuickAdd(TransactionTypeProperty.deposit, locked: true);
    }
  }

  void _openQuickAdd(TransactionTypeProperty type, {required bool locked}) {
    context.push(
      '/transactions/new',
      extra: TransactionFormPreset(
        accountId: widget.account.id,
        accountName: widget.account.attributes.name,
        type: type,
        locked: locked,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final attrs = widget.account.attributes;
    final balance = Money.parse(attrs.currentBalance, attrs.currencyCode);
    final isNegative = balance.amount < 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: ClipRRect(
        borderRadius: AppRadius.mediumBorder,
        child: Stack(
          children: [
            Positioned.fill(
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      color: colors.incomeTint,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: AppSpacing.lg),
                      child: _dragExtent > 4
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.south_west,
                                  size: 16,
                                  color: colors.income,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  'Income',
                                  style: TextStyle(
                                    color: colors.income,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            )
                          : null,
                    ),
                  ),
                  Expanded(
                    child: Container(
                      color: colors.expenseTint,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: AppSpacing.lg),
                      child: _dragExtent < -4
                          ? Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'Expense',
                                  style: TextStyle(
                                    color: colors.expense,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.north_east,
                                  size: 16,
                                  color: colors.expense,
                                ),
                              ],
                            )
                          : null,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: _dragging
                  ? Duration.zero
                  : const Duration(milliseconds: 250),
              curve: Curves.easeOutCubic,
              transform: Matrix4.translationValues(_dragExtent, 0, 0),
              child: GestureDetector(
                onHorizontalDragUpdate: _onDragUpdate,
                onHorizontalDragEnd: _onDragEnd,
                onTap: () => context.push('/accounts/${widget.account.id}'),
                child: Container(
                  color: colors.surface,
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
                                _roleLabel(attrs.accountRole!),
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
            ),
          ],
        ),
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
