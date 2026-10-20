import 'package:built_collection/built_collection.dart';
import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/offline/offline_queue.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_segmented_control.dart';
import '../../../core/widgets/app_text_field.dart';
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

/// A preset asset account (and transaction type) to prefill quick-add with,
/// e.g. from a dashboard account row. [locked] means the account field
/// starts as a read-only row with a "Change" link to unlock it, rather than
/// a plain editable field. The account can be left out (a captured
/// notification whose source isn't mapped to an account yet) to prefill
/// just the other fields.
class TransactionFormPreset {
  const TransactionFormPreset({
    required this.accountId,
    required this.accountName,
    required this.type,
    this.locked = false,
    this.counterpartyName,
    this.amount,
    this.date,
  });

  final String? accountId;
  final String? accountName;
  final TransactionTypeProperty type;
  final bool locked;

  /// Prefills the payee/payer field as freeform text (no id), same as if
  /// the user had typed it without picking a suggestion.
  final String? counterpartyName;

  /// Prefills the first split's amount, formatted like `"26.50"`.
  final String? amount;

  final DateTime? date;
}

/// Handles both quick-add (`editingTransaction == null`) and edit
/// (`editingTransaction` pre-fills every field, submit calls update instead
/// of store). See PLAN.md's "Quick-add transaction" feature for the field
/// list this intentionally sticks to, plus the "Split transactions" stretch
/// goal for the multi-row support.
class TransactionFormScreen extends ConsumerStatefulWidget {
  const TransactionFormScreen({
    super.key,
    this.editingTransaction,
    this.preset,
  });

  final TransactionRead? editingTransaction;
  final TransactionFormPreset? preset;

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
  bool _accountUnlocked = false;

  bool _submitting = false;
  bool _deleting = false;
  String? _error;

  bool get _isSplit => _splits.length > 1;

  bool get _accountLocked =>
      !widget.isEditing &&
      (widget.preset?.locked ?? false) &&
      widget.preset?.accountId != null &&
      !_accountUnlocked;

  Color _typeColor(FireflyColors colors) {
    switch (_type) {
      case TransactionTypeProperty.withdrawal:
        return colors.expense;
      case TransactionTypeProperty.deposit:
        return colors.income;
      default:
        return colors.transfer;
    }
  }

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
      final preset = widget.preset;
      if (preset != null) {
        _type = preset.type;
        _assetAccountController.text = preset.accountName ?? '';
        _assetAccountId = preset.accountId;
        if (preset.counterpartyName != null) {
          _counterAccountController.text = preset.counterpartyName!;
        }
        if (preset.amount != null) {
          _splits.first.amountController.text = preset.amount!;
        }
        if (preset.date != null) _date = preset.date!;
      }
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

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_date),
    );
    if (picked != null) {
      setState(
        () => _date = DateTime(
          _date.year,
          _date.month,
          _date.day,
          picked.hour,
          picked.minute,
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

  /// Firefly's API requires a non-empty description per split, but the
  /// field is optional in this form — an empty one falls back to the
  /// payee/payer/destination name, the same text list tiles show as the
  /// title when there's no description.
  String _effectiveDescription(_SplitRow row) {
    final text = row.descriptionController.text.trim();
    if (text.isNotEmpty) return text;
    final counterName = _counterAccountController.text.trim();
    return counterName.isNotEmpty ? counterName : 'Transaction';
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
              ..description = _effectiveDescription(row)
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
        ref.read(ledgerRevisionProvider.notifier).bump();
        if (mounted) _closeForm();
      } else {
        final splits = [
          for (final row in _splits)
            TransactionSplitStoreBuilder()
              ..type = _type
              ..date = _date.toUtc()
              ..amount = row.amountController.text.trim()
              ..description = _effectiveDescription(row)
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
          ref.read(ledgerRevisionProvider.notifier).bump();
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
        : _effectiveDescription(first);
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
      ref.read(ledgerRevisionProvider.notifier).bump();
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
    final colors = context.colors;
    final color = _typeColor(colors);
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
                padding: const EdgeInsets.all(AppSpacing.lg),
                children: [
                  AppSegmentedControl<TransactionTypeProperty>(
                    selected: _type,
                    segments: const [
                      AppSegment(
                        value: TransactionTypeProperty.withdrawal,
                        label: 'Expense',
                        icon: Icons.north_east,
                      ),
                      AppSegment(
                        value: TransactionTypeProperty.deposit,
                        label: 'Income',
                        icon: Icons.south_west,
                      ),
                      AppSegment(
                        value: TransactionTypeProperty.transfer,
                        label: 'Transfer',
                        icon: Icons.swap_horiz,
                      ),
                    ],
                    onChanged: (type) {
                      setState(() {
                        _type = type;
                        // Counter-account semantics change with type; force
                        // re-selection rather than silently reusing a stale id.
                        _counterAccountController.clear();
                        _counterAccountId = null;
                      });
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  if (!_isSplit)
                    _HeroAmountField(
                      controller: _splits[0].amountController,
                      color: color,
                      autofocus: !widget.isEditing,
                    )
                  else
                    Center(
                      child: Column(
                        children: [
                          Text(
                            'TOTAL',
                            style: Theme.of(context).textTheme.labelLarge,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            _totalAmount.toStringAsFixed(2),
                            style: Theme.of(context).textTheme.displayMedium
                                ?.copyWith(fontSize: 30, color: color),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: AppSpacing.xl),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _DateField(date: _date, onTap: _pickDate),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: _TimeField(date: _date, onTap: _pickTime),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  if (_accountLocked)
                    _LockedAccountField(
                      accountName: _assetAccountController.text,
                      onChangePressed: () =>
                          setState(() => _accountUnlocked = true),
                    )
                  else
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
                  const SizedBox(height: AppSpacing.lg),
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
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      label: 'Split description',
                      controller: _groupTitleController,
                      prefixIcon: const Icon(Icons.call_split),
                    ),
                  ],
                  if (!_isSplit) ...[
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      label: 'Description',
                      controller: _splits[0].descriptionController,
                      hintText: 'Optional',
                      prefixIcon: const Icon(Icons.short_text),
                    ),
                    if (_type != TransactionTypeProperty.transfer) ...[
                      const SizedBox(height: AppSpacing.lg),
                      SearchPickerField<AutocompleteCategory>(
                        label: 'Category',
                        controller: _splits[0].categoryController,
                        hintText: 'None',
                        prefixIcon: Icons.category_outlined,
                        fetcher: (query) async {
                          final response = await ref
                              .read(autocompleteApiProvider)
                              .getCategoriesAC(query: query, limit: 15);
                          return response.data?.toList() ?? [];
                        },
                        labelOf: (c) => c.name,
                        onSelected: (_) {},
                      ),
                    ],
                  ] else
                    for (var i = 0; i < _splits.length; i++)
                      Padding(
                        key: _splits[i].key,
                        padding: const EdgeInsets.only(top: AppSpacing.lg),
                        child: _SplitRowFields(
                          index: i,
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
                  const SizedBox(height: AppSpacing.sm),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: _addSplit,
                      icon: const Icon(Icons.add, size: 18),
                      label: const Text('Add split'),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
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
                    const SizedBox(height: AppSpacing.lg),
                    Text(_error!, style: TextStyle(color: colors.expense)),
                  ],
                  const SizedBox(height: AppSpacing.xl),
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
                  const SizedBox(height: AppSpacing.xl),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroAmountField extends StatelessWidget {
  const _HeroAmountField({
    required this.controller,
    required this.color,
    required this.autofocus,
  });

  final TextEditingController controller;
  final Color color;
  final bool autofocus;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(
      context,
    ).textTheme.displayMedium?.copyWith(fontSize: 38, color: color);
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textAlign: TextAlign.center,
      autofocus: autofocus,
      style: style,
      decoration: InputDecoration(
        filled: false,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        errorBorder: InputBorder.none,
        focusedErrorBorder: InputBorder.none,
        hintText: '0.00',
        hintStyle: style?.copyWith(color: color.withValues(alpha: 0.3)),
        prefixIcon: Icon(
          Icons.payments_outlined,
          color: color.withValues(alpha: 0.5),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 32),
      ),
      validator: (value) {
        final amount = double.tryParse(value?.trim() ?? '');
        if (amount == null || amount <= 0) return 'Enter a valid amount';
        return null;
      },
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.date, required this.onTap});

  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'DATE',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: colors.text.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Material(
          color: colors.surface,
          borderRadius: AppRadius.mediumBorder,
          child: InkWell(
            borderRadius: AppRadius.mediumBorder,
            onTap: onTap,
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              decoration: BoxDecoration(
                border: Border.all(color: colors.divider),
                borderRadius: AppRadius.mediumBorder,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.event_outlined,
                    size: 18,
                    color: colors.text.withValues(alpha: 0.6),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      DateFormat.yMMMd().format(date),
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TimeField extends StatelessWidget {
  const _TimeField({required this.date, required this.onTap});

  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'TIME',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: colors.text.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Material(
          color: colors.surface,
          borderRadius: AppRadius.mediumBorder,
          child: InkWell(
            borderRadius: AppRadius.mediumBorder,
            onTap: onTap,
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              decoration: BoxDecoration(
                border: Border.all(color: colors.divider),
                borderRadius: AppRadius.mediumBorder,
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 18,
                    color: colors.text.withValues(alpha: 0.6),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      DateFormat.jm().format(date),
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _LockedAccountField extends StatelessWidget {
  const _LockedAccountField({
    required this.accountName,
    required this.onChangePressed,
  });

  final String accountName;
  final VoidCallback onChangePressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'ACCOUNT',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: colors.text.withValues(alpha: 0.6),
          ),
        ),
        const SizedBox(height: AppSpacing.xs),
        Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border.all(color: colors.divider),
            borderRadius: AppRadius.mediumBorder,
          ),
          child: Row(
            children: [
              Icon(
                Icons.account_balance_outlined,
                size: 18,
                color: colors.text.withValues(alpha: 0.6),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  accountName,
                  style: Theme.of(context).textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              TextButton(
                onPressed: onChangePressed,
                style: TextButton.styleFrom(
                  minimumSize: Size.zero,
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                ),
                child: const Text('Change'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SplitRowFields extends StatelessWidget {
  const _SplitRowFields({
    required this.index,
    required this.showRemove,
    required this.row,
    required this.onRemove,
    required this.onAmountChanged,
    required this.categoryFetcher,
  });

  final int index;
  final bool showRemove;
  final _SplitRow row;
  final VoidCallback onRemove;
  final VoidCallback onAmountChanged;
  final Future<List<AutocompleteCategory>> Function(String query)
  categoryFetcher;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'SPLIT ${index + 1}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: colors.text.withValues(alpha: 0.6),
                  ),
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
        AppTextField(
          label: 'Amount',
          controller: row.amountController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          prefixIcon: const Icon(Icons.payments_outlined),
          onChanged: (_) => onAmountChanged(),
          validator: (value) {
            final amount = double.tryParse(value?.trim() ?? '');
            if (amount == null || amount <= 0) return 'Enter a valid amount';
            return null;
          },
        ),
        const SizedBox(height: AppSpacing.lg),
        AppTextField(
          label: 'Description',
          controller: row.descriptionController,
          hintText: 'Optional',
          prefixIcon: const Icon(Icons.short_text),
        ),
        const SizedBox(height: AppSpacing.lg),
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
