import 'package:collection/collection.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/money.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/section_kicker.dart';
import '../../dashboard/application/dashboard_providers.dart';
import '../../transactions/presentation/transaction_form_screen.dart';
import '../application/notification_review_providers.dart';
import '../domain/notification_candidate.dart';

/// Swipeable, one-at-a-time review of candidate transactions parsed from
/// captured bank/wallet notifications. Each page offers the same three
/// choices as the capture notification itself: Save as-is, Edit in the full
/// transaction form, or Discard. Resolving a page slides the next pending
/// candidate into its place.
///
/// [focusId] opens on that candidate (a tapped notification); [openEditor]
/// additionally opens the form for it straight away (the notification's
/// "Edit" button), returning here afterwards with the rest of the queue.
class CaptureReviewScreen extends ConsumerStatefulWidget {
  const CaptureReviewScreen({super.key, this.focusId, this.openEditor = false});

  final String? focusId;
  final bool openEditor;

  @override
  ConsumerState<CaptureReviewScreen> createState() =>
      _CaptureReviewScreenState();
}

class _CaptureReviewScreenState extends ConsumerState<CaptureReviewScreen> {
  PageController? _controller;
  int _index = 0;

  /// Accounts picked on a page whose source can't be remembered (an
  /// unrecognized Google Wallet card label) — keyed by candidate id.
  final _accountOverrides = <String, String>{};

  /// Candidates with a save/discard in flight, so their buttons disable.
  final _busy = <String>{};

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  void _ensureController(List<NotificationCandidate> candidates) {
    if (_controller != null) return;
    final focusIndex = candidates.indexWhere((c) => c.id == widget.focusId);
    _index = focusIndex < 0 ? 0 : focusIndex;
    _controller = PageController(initialPage: _index);
    if (widget.openEditor && focusIndex >= 0) {
      final candidate = candidates[focusIndex];
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _edit(candidate);
      });
    }
  }

  String? _accountIdFor(
    NotificationCandidate candidate,
    Map<NotificationSourceAccount, String> mapping,
  ) {
    final source = candidate.account;
    if (source != null) return mapping[source];
    return _accountOverrides[candidate.id];
  }

  Future<void> _setAccount(
    NotificationCandidate candidate,
    String? accountId,
  ) async {
    final source = candidate.account;
    if (source != null) {
      await ref
          .read(notificationSourceMappingProvider.notifier)
          .setAccount(source, accountId);
    } else {
      setState(() {
        if (accountId == null) {
          _accountOverrides.remove(candidate.id);
        } else {
          _accountOverrides[candidate.id] = accountId;
        }
      });
    }
  }

  AccountRead? _accountFor(NotificationCandidate candidate) {
    final mapping =
        ref.read(notificationSourceMappingProvider).value ?? const {};
    final accounts = ref.read(assetAccountsProvider).value ?? const [];
    final id = _accountIdFor(candidate, mapping);
    return accounts.firstWhereOrNull((a) => a.id == id);
  }

  Future<void> _save(NotificationCandidate candidate) async {
    final account = _accountFor(candidate);
    if (account == null) return;
    setState(() => _busy.add(candidate.id));
    final messenger = ScaffoldMessenger.of(context);
    try {
      final outcome = await ref
          .read(notificationCandidatesProvider.notifier)
          .quickSave(candidate, account.id);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            outcome == QuickSaveOutcome.queued
                ? "Saved offline — it'll sync once you're back online."
                : 'Saved to ${account.attributes.name}.',
          ),
        ),
      );
    } on FireflyException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _busy.remove(candidate.id));
    }
  }

  Future<void> _edit(NotificationCandidate candidate) async {
    // Opened straight from a notification's "Edit" button, this runs before
    // the pages have finished loading the mapping and accounts.
    try {
      await ref.read(notificationSourceMappingProvider.future);
      await ref.read(assetAccountsProvider.future);
    } catch (_) {
      // Fall through and open the form without an account preset.
    }
    if (!mounted) return;
    final account = _accountFor(candidate);
    final ok = await context.push<bool>(
      '/transactions/new',
      extra: TransactionFormPreset(
        accountId: account?.id,
        accountName: account?.attributes.name,
        type: TransactionTypeProperty.withdrawal,
        locked: account != null,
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

  Future<void> _discard(NotificationCandidate candidate) async {
    setState(() => _busy.add(candidate.id));
    final messenger = ScaffoldMessenger.of(context);
    final notifier = ref.read(notificationCandidatesProvider.notifier);
    try {
      await notifier.resolve(candidate.id);
    } finally {
      if (mounted) setState(() => _busy.remove(candidate.id));
    }
    messenger.showSnackBar(
      SnackBar(
        content: Text('Discarded ${candidate.merchant ?? 'transaction'}.'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () => notifier.unresolve(candidate.id),
        ),
      ),
    );
  }

  void _goTo(int index) {
    _controller?.animateToPage(
      index,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final candidatesAsync = ref.watch(notificationCandidatesProvider);
    final candidates = candidatesAsync.value ?? const [];

    // A resolved last page leaves the controller past the end — pull it
    // back onto what's now the last candidate.
    ref.listen(notificationCandidatesProvider, (previous, next) {
      final length = next.value?.length ?? 0;
      if (length == 0 || _index < length) return;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted || _controller?.hasClients != true) return;
        _controller!.jumpToPage(length - 1);
        setState(() => _index = length - 1);
      });
    });

    if (candidates.isNotEmpty) _ensureController(candidates);
    final count = candidates.length;
    final shownIndex = count == 0 ? 0 : _index.clamp(0, count - 1);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Captured transactions'),
        actions: [
          if (count > 1) ...[
            IconButton(
              tooltip: 'Previous',
              onPressed: shownIndex > 0 ? () => _goTo(shownIndex - 1) : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Center(
              child: Text(
                '${shownIndex + 1} / $count',
                style: Theme.of(context).textTheme.labelLarge,
              ),
            ),
            IconButton(
              tooltip: 'Next',
              onPressed: shownIndex < count - 1
                  ? () => _goTo(shownIndex + 1)
                  : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ],
          const SizedBox(width: AppSpacing.sm),
        ],
        bottom: count > 1
            ? PreferredSize(
                preferredSize: const Size.fromHeight(2),
                child: LinearProgressIndicator(
                  value: (shownIndex + 1) / count,
                  minHeight: 2,
                ),
              )
            : null,
      ),
      body: SafeArea(
        child: AsyncValueView(
          value: candidatesAsync,
          onRetry: () => ref.invalidate(notificationCandidatesProvider),
          data: (candidates) {
            if (candidates.isEmpty) return const _AllCaughtUp();
            return PageView.builder(
              controller: _controller,
              itemCount: candidates.length,
              onPageChanged: (index) => setState(() => _index = index),
              // Keeps each page's state attached to its candidate as earlier
              // ones get resolved and the list shifts underneath.
              findChildIndexCallback: (key) {
                final id = (key as ValueKey<String>).value;
                final index = candidates.indexWhere((c) => c.id == id);
                return index < 0 ? null : index;
              },
              itemBuilder: (context, index) {
                final candidate = candidates[index];
                return _CandidatePage(
                  key: ValueKey(candidate.id),
                  candidate: candidate,
                  busy: _busy.contains(candidate.id),
                  accountIdFor: _accountIdFor,
                  onAccountChanged: (id) => _setAccount(candidate, id),
                  onSave: () => _save(candidate),
                  onEdit: () => _edit(candidate),
                  onDiscard: () => _discard(candidate),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _CandidatePage extends ConsumerWidget {
  const _CandidatePage({
    super.key,
    required this.candidate,
    required this.busy,
    required this.accountIdFor,
    required this.onAccountChanged,
    required this.onSave,
    required this.onEdit,
    required this.onDiscard,
  });

  final NotificationCandidate candidate;
  final bool busy;
  final String? Function(
    NotificationCandidate candidate,
    Map<NotificationSourceAccount, String> mapping,
  )
  accountIdFor;
  final ValueChanged<String?> onAccountChanged;
  final VoidCallback onSave;
  final VoidCallback onEdit;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final textTheme = Theme.of(context).textTheme;
    final mapping =
        ref.watch(notificationSourceMappingProvider).value ?? const {};
    final accountsAsync = ref.watch(assetAccountsProvider);
    final accounts = accountsAsync.value ?? const <AccountRead>[];

    // Guards against a mapping pointing at an account that no longer
    // exists (deleted in Firefly since it was mapped).
    final mappedId = accountIdFor(candidate, mapping);
    final accountId = accounts.any((a) => a.id == mappedId) ? mappedId : null;

    final sourceLabel =
        candidate.account?.label ??
        candidate.rawSourceLabel ??
        'Unknown source';
    final when = candidate.timestamp.toLocal();

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SectionKicker(
                    'Captured from $sourceLabel',
                    subtitle:
                        '${DateFormat.yMMMEd().format(when)} · '
                        '${DateFormat.Hm().format(when)}',
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    Money(candidate.amount, 'RON').format(),
                    style: textTheme.displayMedium?.copyWith(
                      color: colors.expense,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    candidate.merchant ?? 'Unknown merchant',
                    style: textTheme.headlineMedium,
                  ),
                  if (candidate.merchant == null) ...[
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      "The notification didn't name a merchant — use Edit to "
                      'add a payee.',
                      style: textTheme.bodySmall,
                    ),
                  ],
                  const SizedBox(height: AppSpacing.xl),
                  InputDecorator(
                    decoration: InputDecoration(
                      labelText: 'Account',
                      helperText: candidate.account != null
                          ? 'Remembered for every $sourceLabel capture.'
                          : null,
                      helperMaxLines: 2,
                      errorText: accountsAsync.hasError
                          ? "Couldn't load accounts."
                          : null,
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String?>(
                        value: accountId,
                        isExpanded: true,
                        isDense: true,
                        hint: Text(
                          accountsAsync.isLoading && accounts.isEmpty
                              ? 'Loading accounts…'
                              : 'Pick an account',
                        ),
                        items: [
                          for (final account in accounts)
                            DropdownMenuItem(
                              value: account.id,
                              child: Text(
                                account.attributes.name,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                        ],
                        onChanged: busy ? null : onAccountChanged,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: busy ? null : onDiscard,
                  icon: Icon(
                    Icons.delete_outline,
                    size: 18,
                    color: busy ? null : colors.expense,
                  ),
                  label: Text(
                    'Discard',
                    style: TextStyle(color: busy ? null : colors.expense),
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: busy ? null : onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 18),
                  label: const Text('Edit'),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: FilledButton.icon(
                  onPressed: busy || accountId == null ? null : onSave,
                  icon: busy
                      ? const SizedBox.square(
                          dimension: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.check, size: 18),
                  label: const Text('Save'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AllCaughtUp extends StatelessWidget {
  const _AllCaughtUp();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.done_all,
              size: 40,
              color: context.colors.text.withValues(alpha: 0.5),
            ),
            const SizedBox(height: AppSpacing.md),
            Text('All caught up', style: textTheme.headlineMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'No captured transactions left to review.',
              style: textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.lg),
            OutlinedButton(
              onPressed: () =>
                  context.canPop() ? context.pop() : context.go('/dashboard'),
              child: const Text('Done'),
            ),
          ],
        ),
      ),
    );
  }
}
