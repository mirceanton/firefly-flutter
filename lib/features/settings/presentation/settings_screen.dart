import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/auth/auth_state.dart';
import '../../../core/network/firefly_api.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_segmented_control.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/period_dropdown.dart';
import '../../../core/widgets/search_picker_field.dart';
import '../../dashboard/application/dashboard_providers.dart';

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
                        'Investments / savings tracking',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Pick the category or tag you use for money moved '
                        'into savings or investments — it drives the third '
                        "page of the dashboard's swipeable hero.",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      _InvestmentFilterPicker(settings: settings),
                    ],
                  ),
                ),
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

class _InvestmentFilterPicker extends ConsumerStatefulWidget {
  const _InvestmentFilterPicker({required this.settings});

  final DashboardSettings settings;

  @override
  ConsumerState<_InvestmentFilterPicker> createState() =>
      _InvestmentFilterPickerState();
}

class _InvestmentFilterPickerState
    extends ConsumerState<_InvestmentFilterPicker> {
  late InvestmentFilterType _type;
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _type =
        widget.settings.investmentFilterType ?? InvestmentFilterType.category;
    _controller = TextEditingController(
      text: widget.settings.investmentFilterValue ?? '',
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _save(String value) {
    ref
        .read(dashboardSettingsProvider.notifier)
        .setInvestmentFilter(
          type: value.isEmpty ? null : _type,
          value: value.isEmpty ? null : value,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppSegmentedControl<InvestmentFilterType>(
          selected: _type,
          segments: const [
            AppSegment(
              value: InvestmentFilterType.category,
              label: 'Category',
              icon: Icons.folder_outlined,
            ),
            AppSegment(
              value: InvestmentFilterType.tag,
              label: 'Tag',
              icon: Icons.label_outline,
            ),
          ],
          onChanged: (type) {
            setState(() {
              _type = type;
              _controller.clear();
            });
            _save('');
          },
        ),
        const SizedBox(height: AppSpacing.sm),
        if (_type == InvestmentFilterType.category)
          SearchPickerField<AutocompleteCategory>(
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
            onSelected: (c) => _save(c.name),
            onChanged: (value) {
              if (value.isEmpty) _save('');
            },
          )
        else
          SearchPickerField<AutocompleteTag>(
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
            onSelected: (t) => _save(t.tag),
            onChanged: (value) {
              if (value.isEmpty) _save('');
            },
          ),
      ],
    );
  }
}
