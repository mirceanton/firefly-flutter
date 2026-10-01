import 'package:collection/collection.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../dashboard/application/dashboard_providers.dart';
import '../../transactions/presentation/transaction_form_screen.dart';
import '../application/notification_review_providers.dart';
import '../domain/notification_candidate.dart';

/// Review queue for candidate transactions parsed and correlated from
/// captured bank/wallet notifications — nothing here reaches Firefly until
/// the user confirms it via the normal transaction form.
class NotificationReviewScreen extends ConsumerWidget {
  const NotificationReviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final candidatesAsync = ref.watch(notificationCandidatesProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Captured transactions')),
      body: SafeArea(
        child: AsyncValueView(
          value: candidatesAsync,
          onRetry: () => ref.invalidate(notificationCandidatesProvider),
          data: (candidates) {
            if (candidates.isEmpty) {
              return const Center(
                child: Text('No pending captured transactions.'),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
              itemCount: candidates.length,
              separatorBuilder: (context, _) => const Divider(height: 1),
              itemBuilder: (context, index) =>
                  _CandidateTile(candidate: candidates[index]),
            );
          },
        ),
      ),
    );
  }
}

class _CandidateTile extends ConsumerWidget {
  const _CandidateTile({required this.candidate});

  final NotificationCandidate candidate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    final mapping =
        ref.watch(notificationSourceMappingProvider).value ?? const {};
    final accounts = ref.watch(assetAccountsProvider).value ?? const [];

    final accountId = candidate.account == null
        ? null
        : mapping[candidate.account];
    final account = accountId == null
        ? null
        : accounts.firstWhereOrNull((a) => a.id == accountId);

    final sourceLabel =
        candidate.account?.label ??
        candidate.rawSourceLabel ??
        'Unknown source';

    return ListTile(
      leading: Icon(
        Icons.notifications_outlined,
        color: account != null ? colorScheme.primary : colorScheme.outline,
      ),
      title: Text(candidate.merchant ?? 'Unknown merchant'),
      subtitle: Text(
        account != null
            ? '$sourceLabel · ${DateFormat.yMMMd().add_jm().format(candidate.timestamp.toLocal())}'
            : 'Map an account for "$sourceLabel" in Settings to add this.',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: account != null ? null : TextStyle(color: colorScheme.error),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(Money(candidate.amount, 'RON').format()),
          IconButton(
            tooltip: 'Dismiss',
            icon: const Icon(Icons.close),
            onPressed: () => ref
                .read(notificationCandidatesProvider.notifier)
                .resolve(candidate.id),
          ),
        ],
      ),
      onTap: account == null ? null : () => _confirm(context, ref, account),
    );
  }

  Future<void> _confirm(
    BuildContext context,
    WidgetRef ref,
    AccountRead account,
  ) async {
    final ok = await context.push<bool>(
      '/transactions/new',
      extra: TransactionFormPreset(
        accountId: account.id,
        accountName: account.attributes.name,
        type: TransactionTypeProperty.withdrawal,
        locked: true,
        counterpartyName: candidate.merchant,
        amount: candidate.amount.toStringAsFixed(2),
        date: candidate.timestamp.toLocal(),
      ),
    );
    if (ok == true) {
      await ref
          .read(notificationCandidatesProvider.notifier)
          .resolve(candidate.id);
    }
  }
}
