import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/auth/app_lock_providers.dart';
import '../../../core/auth/auth_state.dart';
import '../../../core/native/notification_capture.dart';
import '../../../core/network/firefly_api.dart';
import 'notification_capture_app_picker_screen.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_segmented_control.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/period_dropdown.dart';
import '../../../core/widgets/search_picker_field.dart';
import '../../dashboard/application/dashboard_providers.dart';
import '../../notifications/application/notification_review_providers.dart';
import '../../notifications/presentation/capture_inbox.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final authState = ref.watch(authNotifierProvider).value;
    final baseUrl = authState is Authenticated
        ? authState.credentials.baseUrl
        : '';
    final settingsAsync = ref.watch(dashboardSettingsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                Text(
                  'INSTANCE URL',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colors.text.withValues(alpha: 0.6),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.md,
                  ),
                  decoration: BoxDecoration(
                    color: colors.surface,
                    border: Border.all(color: colors.divider),
                    borderRadius: AppRadius.mediumBorder,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.link,
                        size: 18,
                        color: colors.text.withValues(alpha: 0.6),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(
                          baseUrl,
                          style: Theme.of(context).textTheme.bodyMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Theme follows your system setting (light / dark).',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'DASHBOARD',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                AsyncValueView(
                  value: settingsAsync,
                  onRetry: () => ref.invalidate(dashboardSettingsProvider),
                  data: (settings) => Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              'Period shown on home',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                          PeriodDropdown(
                            selected: settings.period,
                            onChanged: (p) => ref
                                .read(dashboardSettingsProvider.notifier)
                                .setPeriod(p),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Savings tracking',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'How the third page of the dashboard\'s swipeable '
                        'hero computes "savings": a balance delta across '
                        'chosen savings accounts, or the total of a '
                        'category/tag you use for savings transactions.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _SavingsSourcePicker(settings: settings),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text('SECURITY', style: Theme.of(context).textTheme.labelLarge),
                const SizedBox(height: AppSpacing.md),
                const _AppLockToggle(),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'TRANSACTION CAPTURE',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                const _NotificationSourceMappingSection(),
                const SizedBox(height: AppSpacing.md),
                const _NotificationReviewButton(),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  'NOTIFICATION CAPTURE',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.md),
                const _NotificationCaptureSection(),
                const SizedBox(height: AppSpacing.xxl),
                OutlinedButton.icon(
                  onPressed: () => _disconnect(context, ref),
                  icon: Icon(Icons.close, size: 18, color: colors.expense),
                  label: Text(
                    'Disconnect',
                    style: TextStyle(color: colors.expense),
                  ),
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: colors.expense),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _disconnect(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Disconnect?'),
        content: const Text(
          "You'll need your instance URL and Personal Access Token again to reconnect.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Disconnect'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(authNotifierProvider.notifier).signOut();
    if (context.mounted) context.go('/setup');
  }
}

class _SavingsSourcePicker extends ConsumerStatefulWidget {
  const _SavingsSourcePicker({required this.settings});

  final DashboardSettings settings;

  @override
  ConsumerState<_SavingsSourcePicker> createState() =>
      _SavingsSourcePickerState();
}

class _SavingsSourcePickerState extends ConsumerState<_SavingsSourcePicker> {
  late SavingsSourceType _type;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _type = widget.settings.savingsSourceType;
    _controller = TextEditingController(
      text: widget.settings.savingsFilterValue ?? '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _saveValue(String value) {
    ref
        .read(dashboardSettingsProvider.notifier)
        .setSavingsFilter(type: _type, value: value.isEmpty ? null : value);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSegmentedControl<SavingsSourceType>(
          selected: _type,
          segments: const [
            AppSegment(
              value: SavingsSourceType.accounts,
              label: 'Accounts',
              icon: Icons.savings_outlined,
            ),
            AppSegment(
              value: SavingsSourceType.category,
              label: 'Category',
              icon: Icons.folder_outlined,
            ),
            AppSegment(
              value: SavingsSourceType.tag,
              label: 'Tag',
              icon: Icons.label_outline,
            ),
          ],
          onChanged: (type) {
            setState(() {
              _type = type;
              _controller.clear();
            });
            ref
                .read(dashboardSettingsProvider.notifier)
                .setSavingsFilter(type: type, value: null);
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        switch (_type) {
          SavingsSourceType.category => SearchPickerField<AutocompleteCategory>(
            label: 'Category',
            controller: _controller,
            hintText: 'None selected',
            prefixIcon: Icons.folder_outlined,
            fetcher: (query) async {
              final response = await ref
                  .read(autocompleteApiProvider)
                  .getCategoriesAC(query: query, limit: 15);
              return response.data?.toList() ?? [];
            },
            labelOf: (c) => c.name,
            onSelected: (c) => _saveValue(c.name),
            onChanged: (value) {
              if (value.isEmpty) _saveValue('');
            },
          ),
          SavingsSourceType.tag => SearchPickerField<AutocompleteTag>(
            label: 'Tag',
            controller: _controller,
            hintText: 'None selected',
            prefixIcon: Icons.label_outline,
            fetcher: (query) async {
              final response = await ref
                  .read(autocompleteApiProvider)
                  .getTagAC(query: query, limit: 15);
              return response.data?.toList() ?? [];
            },
            labelOf: (t) => t.tag,
            onSelected: (t) => _saveValue(t.tag),
            onChanged: (value) {
              if (value.isEmpty) _saveValue('');
            },
          ),
          SavingsSourceType.accounts => _SavingsAccountsPicker(
            settings: widget.settings,
          ),
        },
      ],
    );
  }
}

class _SavingsAccountsPicker extends ConsumerWidget {
  const _SavingsAccountsPicker({required this.settings});

  final DashboardSettings settings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final accountsAsync = ref.watch(allSavingsAccountsProvider);
    return AsyncValueView(
      value: accountsAsync,
      onRetry: () => ref.invalidate(allSavingsAccountsProvider),
      data: (accounts) {
        if (accounts.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Text(
              "No accounts have Firefly's Savings role yet — set that on "
              "an asset account to include it here.",
              style: Theme.of(context).textTheme.bodySmall,
            ),
          );
        }
        final selected = settings.savingsAccountIds;
        return Column(
          children: [
            for (final account in accounts)
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                dense: true,
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(account.attributes.name),
                value: selected == null || selected.contains(account.id),
                onChanged: (checked) {
                  final allIds = accounts.map((a) => a.id).toSet();
                  final current = selected ?? Set<String>.from(allIds);
                  final next = Set<String>.from(current);
                  if (checked ?? false) {
                    next.add(account.id);
                  } else {
                    next.remove(account.id);
                  }
                  ref
                      .read(dashboardSettingsProvider.notifier)
                      .setSavingsAccountIds(
                        next.length == allIds.length ? null : next,
                      );
                },
              ),
          ],
        );
      },
    );
  }
}

class _AppLockToggle extends ConsumerWidget {
  const _AppLockToggle();

  Future<void> _onChanged(
    BuildContext context,
    WidgetRef ref,
    bool enable,
  ) async {
    final notifier = ref.read(appLockEnabledProvider.notifier);
    if (!enable) {
      await notifier.setEnabled(false);
      return;
    }
    final auth = ref.read(localAuthProvider);
    if (!await isBiometricLockSupported(auth)) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              "This device doesn't support biometric or device unlock.",
            ),
          ),
        );
      }
      return;
    }
    final confirmed = await tryAuthenticate(
      auth,
      reason: 'Confirm to enable app lock',
    );
    if (confirmed) {
      await notifier.setEnabled(true);
    } else if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not verify — app lock was not enabled.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appLockAsync = ref.watch(appLockEnabledProvider);
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: const Text('App lock'),
      subtitle: const Text(
        'Require fingerprint, face, or device unlock to open the app.',
      ),
      value: appLockAsync.value ?? false,
      onChanged: appLockAsync.isLoading
          ? null
          : (enable) => _onChanged(context, ref, enable),
    );
  }
}

/// One Firefly asset account picker per [NotificationSourceAccount] — which
/// account a captured Revolut/Raiffeisen/Ticket Restaurant notification
/// should become a transaction against. A candidate whose source has no
/// mapping here shows up disabled in the review queue.
class _NotificationSourceMappingSection extends ConsumerWidget {
  const _NotificationSourceMappingSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mappingAsync = ref.watch(notificationSourceMappingProvider);
    final accountsAsync = ref.watch(assetAccountsProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Which Firefly account each captured payment source maps to.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        AsyncValueView(
          value: accountsAsync,
          onRetry: () => ref.invalidate(assetAccountsProvider),
          data: (accounts) => Column(
            children: [
              for (final source in NotificationSourceAccount.values)
                _SourceAccountRow(
                  source: source,
                  accounts: accounts,
                  selectedId: mappingAsync.value?[source],
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SourceAccountRow extends ConsumerWidget {
  const _SourceAccountRow({
    required this.source,
    required this.accounts,
    required this.selectedId,
  });

  final NotificationSourceAccount source;
  final List<AccountRead> accounts;
  final String? selectedId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Guards against a mapping pointing at an account that no longer
    // exists (deleted in Firefly since it was mapped here).
    final validSelectedId = accounts.any((a) => a.id == selectedId)
        ? selectedId
        : null;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Expanded(child: Text(source.label)),
          DropdownButton<String?>(
            value: validSelectedId,
            hint: const Text('Not mapped'),
            items: [
              const DropdownMenuItem(value: null, child: Text('Not mapped')),
              for (final account in accounts)
                DropdownMenuItem(
                  value: account.id,
                  child: Text(account.attributes.name),
                ),
            ],
            onChanged: (accountId) => ref
                .read(notificationSourceMappingProvider.notifier)
                .setAccount(source, accountId),
          ),
        ],
      ),
    );
  }
}

class _NotificationReviewButton extends ConsumerWidget {
  const _NotificationReviewButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(notificationCandidatesProvider).value?.length;
    return OutlinedButton.icon(
      onPressed: () => openCaptureReview(context),
      icon: const Icon(Icons.receipt_long_outlined, size: 18),
      label: Text(
        count == null || count == 0
            ? 'Review captured transactions'
            : 'Review captured transactions ($count pending)',
      ),
    );
  }
}

class _NotificationCaptureSection extends StatefulWidget {
  const _NotificationCaptureSection();

  @override
  State<_NotificationCaptureSection> createState() =>
      _NotificationCaptureSectionState();
}

class _NotificationCaptureSectionState
    extends State<_NotificationCaptureSection>
    with WidgetsBindingObserver {
  late Future<int> _countFuture;
  late Future<Set<String>> _trackedFuture;
  late Future<NotificationCaptureStatus> _statusFuture;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _countFuture = countCapturedNotifications();
    _trackedFuture = getTrackedPackages();
    _statusFuture = getNotificationCaptureStatus();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Both permissions are granted outside the app (system settings / the
  // Android 13+ dialog) — re-check whenever the user comes back.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  void _refresh() {
    setState(() {
      _countFuture = countCapturedNotifications();
      _trackedFuture = getTrackedPackages();
      _statusFuture = getNotificationCaptureStatus();
    });
  }

  Future<void> _enableAlerts() async {
    await requestCaptureAlertPermission();
    // Android only shows its dialog a limited number of times; past that
    // (or before Android 13, where there's no dialog) the switch lives in
    // the app's notification settings.
    final status = await getNotificationCaptureStatus();
    if (!status.alertsEnabled) await openAppNotificationSettings();
    _refresh();
  }

  Future<void> _openPicker(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const NotificationCaptureAppPickerScreen(),
      ),
    );
    _refresh();
  }

  Future<void> _export(BuildContext context) async {
    final file = await notificationCaptureFile();
    if (!file.existsSync() || await file.length() == 0) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No captured notifications yet.')),
        );
      }
      return;
    }
    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path)],
        subject: 'Firefly Companion — captured notification samples',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Reads payment notifications from the apps you pick below and '
          'turns them into transactions to review. The raw notifications '
          'never leave the device unless you tap Export.',
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        FutureBuilder<NotificationCaptureStatus>(
          future: _statusFuture,
          builder: (context, snapshot) {
            final status = snapshot.data;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                OutlinedButton.icon(
                  onPressed: openNotificationAccessSettings,
                  icon: Icon(
                    status?.listenerAccessGranted == true
                        ? Icons.check
                        : Icons.notifications_active_outlined,
                    size: 18,
                  ),
                  label: Text(
                    status?.listenerAccessGranted == true
                        ? 'Notification access granted'
                        : 'Grant notification access',
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                OutlinedButton.icon(
                  onPressed: status?.alertsEnabled == true
                      ? openAppNotificationSettings
                      : _enableAlerts,
                  icon: Icon(
                    status?.alertsEnabled == true
                        ? Icons.check
                        : Icons.notification_add_outlined,
                    size: 18,
                  ),
                  label: Text(
                    status?.alertsEnabled == true
                        ? 'Capture alerts on'
                        : 'Turn on capture alerts',
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        FutureBuilder<Set<String>>(
          future: _trackedFuture,
          builder: (context, snapshot) {
            final tracked = snapshot.data;
            return OutlinedButton.icon(
              onPressed: () => _openPicker(context),
              icon: const Icon(Icons.apps_outlined, size: 18),
              label: Text(
                tracked == null
                    ? 'Choose apps to track'
                    : tracked.isEmpty
                    ? 'Choose apps to track'
                    : 'Tracking ${tracked.length} app'
                          '${tracked.length == 1 ? '' : 's'}',
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        FutureBuilder<int>(
          future: _countFuture,
          builder: (context, snapshot) {
            final count = snapshot.data;
            return Row(
              children: [
                Expanded(
                  child: Text(
                    count == null
                        ? 'Checking captured samples…'
                        : '$count sample${count == 1 ? '' : 's'} captured',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                IconButton(
                  onPressed: _refresh,
                  icon: const Icon(Icons.refresh, size: 18),
                  tooltip: 'Refresh',
                ),
              ],
            );
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        FilledButton.icon(
          onPressed: () => _export(context),
          icon: const Icon(Icons.ios_share, size: 18),
          label: const Text('Export'),
        ),
      ],
    );
  }
}
