import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_segmented_control.dart';
import '../../../core/widgets/search_picker_field.dart';
import '../application/transactions_providers.dart';
import '../domain/transaction_filter.dart';

Future<void> showTransactionFilterSheet(BuildContext context, WidgetRef ref) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => const _TransactionFilterSheet(),
  );
}

class _TransactionFilterSheet extends ConsumerStatefulWidget {
  const _TransactionFilterSheet();

  @override
  ConsumerState<_TransactionFilterSheet> createState() =>
      _TransactionFilterSheetState();
}

class _TransactionFilterSheetState
    extends ConsumerState<_TransactionFilterSheet> {
  late TransactionFilter _draft;
  late final TextEditingController _accountController;
  late final TextEditingController _categoryController;
  late final TextEditingController _tagController;

  @override
  void initState() {
    super.initState();
    _draft = ref.read(transactionFilterProvider);
    _accountController = TextEditingController(text: _draft.accountName ?? '');
    _categoryController = TextEditingController(
      text: _draft.categoryName ?? '',
    );
    _tagController = TextEditingController(text: _draft.tagName ?? '');
  }

  @override
  void dispose() {
    _accountController.dispose();
    _categoryController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  Future<void> _pickDateRange() async {
    final now = DateTime.now();
    final picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(now.year - 10),
      lastDate: DateTime(now.year + 1),
      initialDateRange: _draft.start != null && _draft.end != null
          ? DateTimeRange(start: _draft.start!, end: _draft.end!)
          : null,
    );
    if (picked != null) {
      setState(() {
        _draft = _draft.copyWith(
          start: () => picked.start,
          end: () => picked.end,
        );
      });
    }
  }

  void _apply() {
    ref.read(transactionFilterProvider.notifier).set(_draft);
    Navigator.of(context).pop();
  }

  void _clear() {
    ref.read(transactionFilterProvider.notifier).clear();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final dateFormat = DateFormat.yMMMd();
    final rangeLabel = _draft.start != null && _draft.end != null
        ? '${dateFormat.format(_draft.start!)} – ${dateFormat.format(_draft.end!)}'
        : 'Any date';

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Filter transactions',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _pickDateRange,
              icon: const Icon(Icons.date_range_outlined),
              label: Text(rangeLabel),
            ),
            const SizedBox(height: 16),
            Text(
              'TYPE',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: colors.text.withValues(alpha: 0.6),
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            AppSegmentedControl<TransactionTypeProperty?>(
              segments: const [
                AppSegment(value: null, label: 'All'),
                AppSegment(
                  value: TransactionTypeProperty.withdrawal,
                  label: 'Expense',
                ),
                AppSegment(
                  value: TransactionTypeProperty.deposit,
                  label: 'Income',
                ),
                AppSegment(
                  value: TransactionTypeProperty.transfer,
                  label: 'Transfer',
                ),
              ],
              selected: _draft.type,
              onChanged: (value) =>
                  setState(() => _draft = _draft.copyWith(type: () => value)),
            ),
            const SizedBox(height: 12),
            SearchPickerField<AutocompleteAccount>(
              label: 'Account',
              controller: _accountController,
              hintText: 'Any account',
              prefixIcon: Icons.account_balance_outlined,
              fetcher: (query) async {
                final response = await ref
                    .read(autocompleteApiProvider)
                    .getAccountsAC(query: query, limit: 15);
                return response.data?.toList() ?? [];
              },
              labelOf: (a) => a.name,
              onSelected: (a) =>
                  _draft = _draft.copyWith(accountName: () => a.name),
              onChanged: (value) {
                if (value.isEmpty) {
                  _draft = _draft.copyWith(accountName: () => null);
                }
              },
            ),
            const SizedBox(height: 12),
            SearchPickerField<AutocompleteCategory>(
              label: 'Category',
              controller: _categoryController,
              hintText: 'Any category',
              prefixIcon: Icons.category_outlined,
              fetcher: (query) async {
                final response = await ref
                    .read(autocompleteApiProvider)
                    .getCategoriesAC(query: query, limit: 15);
                return response.data?.toList() ?? [];
              },
              labelOf: (c) => c.name,
              onSelected: (c) => setState(() {
                _draft = _draft.copyWith(
                  categoryName: () => c.name,
                  noCategory: false,
                );
              }),
              onChanged: (value) {
                if (value.isEmpty) {
                  _draft = _draft.copyWith(categoryName: () => null);
                }
              },
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text('No category'),
              value: _draft.noCategory,
              onChanged: (checked) => setState(() {
                _draft = _draft.copyWith(noCategory: checked ?? false);
                if (checked ?? false) {
                  _categoryController.clear();
                  _draft = _draft.copyWith(categoryName: () => null);
                }
              }),
            ),
            const SizedBox(height: 12),
            SearchPickerField<AutocompleteTag>(
              label: 'Tag',
              controller: _tagController,
              hintText: 'Any tag',
              prefixIcon: Icons.label_outline,
              fetcher: (query) async {
                final response = await ref
                    .read(autocompleteApiProvider)
                    .getTagAC(query: query, limit: 15);
                return response.data?.toList() ?? [];
              },
              labelOf: (t) => t.tag,
              onSelected: (t) => _draft = _draft.copyWith(tagName: () => t.tag),
              onChanged: (value) {
                if (value.isEmpty) {
                  _draft = _draft.copyWith(tagName: () => null);
                }
              },
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _clear,
                    child: const Text('Clear all'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: _apply,
                    child: const Text('Apply'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
