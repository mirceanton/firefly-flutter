import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/widgets/search_picker_field.dart';
import '../../../core/widgets/tag_picker_field.dart';
import '../application/transactions_providers.dart';

/// Firefly returns amounts as decimal strings with a fixed (currency-driven)
/// number of decimal places, e.g. "15.000000000000" — strip that down to
/// what a user would actually type before putting it in an editable field.
String _cleanAmount(String raw) {
  final value = double.tryParse(raw);
  if (value == null) return raw;
  return value == value.truncateToDouble()
      ? value.toStringAsFixed(0)
      : value.toString();
}

/// One line item within a (possibly split) transaction group. Firefly
/// requires a `group_title` on the group whenever there's more than one of
/// these, and treats the `transactions` array on update as authoritative:
/// a split with a `transactionJournalId` gets updated, one without gets
/// created, and any existing split whose id isn't present in the submitted
/// array gets deleted (verified directly against a live instance — this
/// isn't documented in the OpenAPI spec).
class _SplitRow {
  _SplitRow({
    this.transactionJournalId,
    String amount = '',
    String description = '',
    String category = '',
  }) : amountController = TextEditingController(text: amount),
       descriptionController = TextEditingController(text: description),
       categoryController = TextEditingController(text: category);

  final String? transactionJournalId;
  final TextEditingController amountController;
  final TextEditingController descriptionController;
  final TextEditingController categoryController;
  final UniqueKey key = UniqueKey();

  void dispose() {
    amountController.dispose();
    descriptionController.dispose();
    categoryController.dispose();
  }
}

/// Handles both quick-add (`editingTransaction == null`) and edit
/// (`editingTransaction` pre-fills every field, submit calls update instead
/// of store). See PLAN.md's "Quick-add transaction" feature for the field
/// list this intentionally sticks to, plus the "Split transactions" stretch
/// goal for the multi-row support.
class TransactionFormScreen extends ConsumerStatefulWidget {
  const TransactionFormScreen({super.key, this.editingTransaction});

  final TransactionRead? editingTransaction;

  bool get isEditing => editingTransaction != null;

  @override
  ConsumerState<TransactionFormScreen> createState() =>
      _TransactionFormScreenState();
}

class _TransactionFormScreenState extends ConsumerState<TransactionFormScreen> {
  final _formKey = GlobalKey<FormState>();

  TransactionTypeProperty _type = TransactionTypeProperty.withdrawal;
  DateTime _date = DateTime.now();

  final _assetAccountController = TextEditingController();
  final _counterAccountController = TextEditingController();
  final _groupTitleController = TextEditingController();
  List<String> _tags = [];
  late List<_SplitRow> _splits;

  String? _assetAccountId;
  String? _counterAccountId;

  bool _submitting = false;
  bool _deleting = false;
  String? _error;

  bool get _isSplit => _splits.length > 1;

  @override
  void initState() {
    super.initState();
    final editing = widget.editingTransaction;
    if (editing != null) {
      final allSplits = editing.attributes.transactions;
      final split = allSplits.first;
      _type = split.type;
      // split.date comes back UTC-normalized (see the .toUtc() note on
      // submit below); show it in local time or the date picker button and
      // "today" comparisons drift by the server's UTC offset.
      _date = split.date.toLocal();
      _tags = split.tags?.toList() ?? [];
      _groupTitleController.text = editing.attributes.groupTitle ?? '';
      _splits = [
        for (final s in allSplits)
          _SplitRow(
            transactionJournalId: s.transactionJournalId,
            amount: _cleanAmount(s.amount),
            description: s.description,
            category: s.categoryName ?? '',
          ),
      ];

      if (_type == TransactionTypeProperty.deposit) {
        _assetAccountController.text = split.destinationName ?? '';
        _assetAccountId = split.destinationId;
        _counterAccountController.text = split.sourceName ?? '';
        _counterAccountId = split.sourceId;
      } else {
        _assetAccountController.text = split.sourceName ?? '';
        _assetAccountId = split.sourceId;
        _counterAccountController.text = split.destinationName ?? '';
        _counterAccountId = split.destinationId;
      }
    } else {
      _splits = [_SplitRow()];
    }
  }

  @override
  void dispose() {
    _assetAccountController.dispose();
    _counterAccountController.dispose();
    _groupTitleController.dispose();
    for (final split in _splits) {
      split.dispose();
    }
    super.dispose();
  }

  String get _counterLabel {
    switch (_type) {
      case TransactionTypeProperty.withdrawal:
        return 'Payee';
      case TransactionTypeProperty.deposit:
        return 'Payer';
      default:
        return 'To account';
    }
  }

  List<AccountTypeFilter> get _counterAccountTypes {
    switch (_type) {
      case TransactionTypeProperty.withdrawal:
        return [AccountTypeFilter.expense];
      case TransactionTypeProperty.deposit:
        return [AccountTypeFilter.revenue];
      default:
        return [AccountTypeFilter.asset];
    }
  }

  double get _totalAmount => _splits.fold(
    0.0,
    (sum, row) =>
        sum + (double.tryParse(row.amountController.text.trim()) ?? 0),
  );

  void _addSplit() {
    setState(() => _splits.add(_SplitRow()));
  }

  void _removeSplit(_SplitRow row) {
    setState(() {
      _splits.remove(row);
      row.dispose();
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(DateTime.now().year - 10),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null) {
      setState(
        () => _date = DateTime(
          picked.year,
          picked.month,
          picked.day,
          _date.hour,
          _date.minute,
        ),
      );
    }
  }

  ({
    String? sourceId,
    String? sourceName,
    String? destinationId,
    String? destinationName,
  })
  _accountFields() {
    final counterName = _counterAccountController.text.trim();
    if (_type == TransactionTypeProperty.deposit) {
      return (
        sourceId: _counterAccountId,
        sourceName: counterName.isEmpty ? null : counterName,
        destinationId: _assetAccountId,
        destinationName: _assetAccountController.text.trim(),
      );
    }
    return (
      sourceId: _assetAccountId,
      sourceName: _assetAccountController.text.trim(),
      destinationId: _counterAccountId,
      destinationName: counterName.isEmpty ? null : counterName,
    );
  }

  Future<void> _submit() async {
    setState(() => _error = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (_assetAccountId == null) {
      setState(() => _error = 'Select an account from the suggestions list.');
      return;
    }
    if (_type == TransactionTypeProperty.transfer &&
        _counterAccountId == null) {
      setState(
        () =>
            _error = 'Select a destination account from the suggestions list.',
      );
      return;
    }
    if (_isSplit && _groupTitleController.text.trim().isEmpty) {
      setState(() => _error = 'Split transactions need a group title.');
      return;
    }

    setState(() => _submitting = true);
    try {
      final accounts = _accountFields();
      final groupTitle = _isSplit ? _groupTitleController.text.trim() : '';

      if (widget.isEditing) {
        final splits = [
          for (final row in _splits)
            TransactionSplitUpdateBuilder()
              ..transactionJournalId = row.transactionJournalId
              ..type = _type
              // built_value's DateTime serializer requires UTC; _date is
              // picked in local time via showDatePicker.
              ..date = _date.toUtc()
              ..amount = row.amountController.text.trim()
              ..description = row.descriptionController.text.trim()
              ..categoryName = row.categoryController.text.trim()
              ..sourceId = accounts.sourceId
              ..sourceName = accounts.sourceName
              ..destinationId = accounts.destinationId
              ..destinationName = accounts.destinationName
              ..tags = ListBuilder<String>(_tags),
        ];
        final update = TransactionUpdateBuilder()
          ..groupTitle = groupTitle
          ..transactions = ListBuilder<TransactionSplitUpdate>([
            for (final s in splits) s.build(),
          ]);
        await ref
            .read(transactionsApiProvider)
            .updateTransaction(
              id: widget.editingTransaction!.id,
              transactionUpdate: update.build(),
            );
        ref.invalidate(transactionByIdProvider(widget.editingTransaction!.id));
        ref.invalidate(transactionsListProvider);
        if (mounted) _closeForm();
      } else {
        final splits = [
          for (final row in _splits)
            TransactionSplitStoreBuilder()
              ..type = _type
              ..date = _date.toUtc()
              ..amount = row.amountController.text.trim()
              ..description = row.descriptionController.text.trim()
              ..categoryName = row.categoryController.text.trim()
              ..sourceId = accounts.sourceId
              ..sourceName = accounts.sourceName
              ..destinationId = accounts.destinationId
              ..destinationName = accounts.destinationName
              ..tags = ListBuilder<String>(_tags),
        ];
        final storeBuilder = TransactionStoreBuilder()
          ..transactions = ListBuilder<TransactionSplitStore>([
            for (final s in splits) s.build(),
          ]);
        if (_isSplit) storeBuilder.groupTitle = groupTitle;
        final store = storeBuilder.build();

        try {
          await ref
              .read(transactionsApiProvider)
              .storeTransaction(transactionStore: store);
          ref.invalidate(transactionsListProvider);
          if (mounted) _closeForm();
        } on DioException catch (e) {
          if (!isConnectivityError(e)) rethrow;
          await ref
              .read(offlineQueueProvider.notifier)
              .enqueue(store, summary: _queueSummary());
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  "Saved offline — it'll sync automatically once you're back online.",
                ),
              ),
            );
            _closeForm();
          }
        }
      }
    } on DioException catch (e) {
      setState(() => _error = FireflyException.fromDioException(e).message);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String _queueSummary() {
    final first = _splits.first;
    final description = _isSplit
        ? _groupTitleController.text.trim()
        : first.descriptionController.text.trim();
    return '$description · ${_totalAmount.toStringAsFixed(2)}';
  }

  /// Pop back to whatever pushed this form. Falls back to the transactions
  /// list when there's nothing to pop to (e.g. a deep link straight into
  /// `/transactions/new` with no history underneath it).
  void _closeForm() {
    if (context.canPop()) {
      context.pop(true);
    } else {
      context.go('/transactions');
    }
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete transaction?'),
        content: const Text('This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    setState(() => _deleting = true);
    try {
      await ref
          .read(transactionsApiProvider)
          .deleteTransaction(id: widget.editingTransaction!.id);
      ref.invalidate(transactionsListProvider);
      if (mounted) context.go('/transactions');
    } on DioException catch (e) {
      setState(() => _error = FireflyException.fromDioException(e).message);
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final busy = _submitting || _deleting;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit transaction' : 'Add transaction'),
        actions: [
          if (widget.isEditing)
            IconButton(
              tooltip: 'Delete',
              onPressed: busy ? null : _delete,
              icon: const Icon(Icons.delete_outline),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  SegmentedButton<TransactionTypeProperty>(
                    segments: const [
                      ButtonSegment(
                        value: TransactionTypeProperty.withdrawal,
                        label: Text('Expense'),
                        icon: Icon(Icons.arrow_upward),
                      ),
                      ButtonSegment(
                        value: TransactionTypeProperty.deposit,
                        label: Text('Income'),
                        icon: Icon(Icons.arrow_downward),
                      ),
                      ButtonSegment(
                        value: TransactionTypeProperty.transfer,
                        label: Text('Transfer'),
                        icon: Icon(Icons.swap_horiz),
                      ),
                    ],
                    selected: {_type},
                    onSelectionChanged: (selection) {
                      setState(() {
                        _type = selection.first;
                        // Counter-account semantics change with type; force
                        // re-selection rather than silently reusing a stale id.
                        _counterAccountController.clear();
                        _counterAccountId = null;
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton.icon(
                    onPressed: _pickDate,
                    icon: const Icon(Icons.event_outlined),
                    label: Text(DateFormat.yMMMd().format(_date)),
                  ),
                  const SizedBox(height: 16),
                  SearchPickerField<AutocompleteAccount>(
                    label: 'Account',
                    controller: _assetAccountController,
                    prefixIcon: Icons.account_balance_outlined,
                    fetcher: (query) async {
                      final response = await ref
                          .read(autocompleteApiProvider)
                          .getAccountsAC(
                            query: query,
                            types: BuiltList<AccountTypeFilter>([
                              AccountTypeFilter.asset,
                            ]),
                            limit: 15,
                          );
                      return response.data?.toList() ?? [];
                    },
                    labelOf: (a) => a.name,
                    onSelected: (a) => setState(() => _assetAccountId = a.id),
                    onChanged: (_) => _assetAccountId = null,
                  ),
                  const SizedBox(height: 16),
                  SearchPickerField<AutocompleteAccount>(
                    label: _counterLabel,
                    controller: _counterAccountController,
                    prefixIcon: Icons.store_outlined,
                    fetcher: (query) async {
                      final response = await ref
                          .read(autocompleteApiProvider)
                          .getAccountsAC(
                            query: query,
                            types: BuiltList<AccountTypeFilter>(
                              _counterAccountTypes,
                            ),
                            limit: 15,
                          );
                      return response.data?.toList() ?? [];
                    },
                    labelOf: (a) => a.name,
                    onSelected: (a) => setState(() => _counterAccountId = a.id),
                    onChanged: (_) => _counterAccountId = null,
                  ),
                  if (_isSplit) ...[
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _groupTitleController,
                      decoration: const InputDecoration(
                        labelText: 'Split description',
                        helperText:
                            'Shown as the title for this group of splits',
                        prefixIcon: Icon(Icons.call_split),
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  for (var i = 0; i < _splits.length; i++)
                    Padding(
                      key: _splits[i].key,
                      padding: const EdgeInsets.only(bottom: 16),
                      child: _SplitRowFields(
                        index: i,
                        showLabel: _isSplit,
                        showRemove: _splits.length > 1,
                        row: _splits[i],
                        onRemove: () => _removeSplit(_splits[i]),
                        onAmountChanged: () => setState(() {}),
                        categoryFetcher: (query) async {
                          final response = await ref
                              .read(autocompleteApiProvider)
                              .getCategoriesAC(query: query, limit: 15);
                          return response.data?.toList() ?? [];
                        },
                      ),
                    ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _addSplit,
                      icon: const Icon(Icons.add),
                      label: const Text('Add split'),
                    ),
                  ),
                  if (_isSplit) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Total: ${_totalAmount.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                  const SizedBox(height: 16),
                  TagPickerField(
                    selectedTags: _tags,
                    onChanged: (tags) => setState(() => _tags = tags),
                    suggestionsFetcher: (query) async {
                      final response = await ref
                          .read(autocompleteApiProvider)
                          .getTagAC(query: query, limit: 15);
                      return response.data?.map((t) => t.tag).toList() ?? [];
                    },
                  ),
                  if (_error != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: busy ? null : _submit,
                    child: _submitting
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2.5),
                          )
                        : Text(
                            widget.isEditing
                                ? 'Save changes'
                                : 'Add transaction',
                          ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SplitRowFields extends StatelessWidget {
  const _SplitRowFields({
    required this.index,
    required this.showLabel,
    required this.showRemove,
    required this.row,
    required this.onRemove,
    required this.onAmountChanged,
    required this.categoryFetcher,
  });

  final int index;
  final bool showLabel;
  final bool showRemove;
  final _SplitRow row;
  final VoidCallback onRemove;
  final VoidCallback onAmountChanged;
  final Future<List<AutocompleteCategory>> Function(String query)
  categoryFetcher;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (showLabel)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Split ${index + 1}',
                    style: Theme.of(context).textTheme.labelLarge,
                  ),
                ),
                if (showRemove)
                  IconButton(
                    tooltip: 'Remove split',
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: onRemove,
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
          ),
        TextFormField(
          controller: row.amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'Amount',
            prefixIcon: Icon(Icons.payments_outlined),
          ),
          onChanged: (_) => onAmountChanged(),
          validator: (value) {
            final amount = double.tryParse(value?.trim() ?? '');
            if (amount == null || amount <= 0) return 'Enter a valid amount';
            return null;
          },
        ),
        const SizedBox(height: 16),
        TextFormField(
          controller: row.descriptionController,
          decoration: const InputDecoration(
            labelText: 'Description',
            prefixIcon: Icon(Icons.short_text),
          ),
          validator: (value) =>
              (value == null || value.trim().isEmpty) ? 'Required' : null,
        ),
        const SizedBox(height: 16),
        SearchPickerField<AutocompleteCategory>(
          label: 'Category',
          controller: row.categoryController,
          hintText: 'None',
          prefixIcon: Icons.category_outlined,
          fetcher: categoryFetcher,
          labelOf: (c) => c.name,
          onSelected: (_) {},
        ),
      ],
    );
  }
}
