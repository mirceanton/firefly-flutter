import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/date_period.dart';
import '../../../core/widgets/app_text_field.dart';
import '../application/budgets_providers.dart';

Future<void> showBudgetFormSheet(BuildContext context, {BudgetRead? editing}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _BudgetFormSheet(editing: editing),
  );
}

class _BudgetFormSheet extends ConsumerStatefulWidget {
  const _BudgetFormSheet({this.editing});

  final BudgetRead? editing;

  @override
  ConsumerState<_BudgetFormSheet> createState() => _BudgetFormSheetState();
}

class _BudgetFormSheetState extends ConsumerState<_BudgetFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(
    text: widget.editing?.attributes.name ?? '',
  );
  final _limitController = TextEditingController();
  late bool _active = widget.editing?.attributes.active ?? true;
  bool _submitting = false;
  bool _loadingLimit = false;
  String? _error;
  // The budget-limit covering this month, if one already exists — determines
  // whether submitting the limit field means create, update, or delete.
  BudgetLimitRead? _existingLimit;

  bool get _isEditing => widget.editing != null;

  @override
  void initState() {
    super.initState();
    final editing = widget.editing;
    if (editing != null) {
      _loadingLimit = true;
      _loadExistingLimit(editing.id);
    }
  }

  Future<void> _loadExistingLimit(String budgetId) async {
    final range = DatePeriod.monthToDate.range();
    try {
      final response = await ref
          .read(budgetsApiProvider)
          .listBudgetLimitByBudget(
            id: budgetId,
            start: range.start.toDate(),
            end: range.end.toDate(),
          );
      final limits = response.data?.data ?? const <BudgetLimitRead>[];
      final limit = limits.isEmpty ? null : limits.first;
      if (!mounted) return;
      setState(() {
        _existingLimit = limit;
        if (limit != null) {
          _limitController.text = limit.attributes.amount ?? '';
        }
        _loadingLimit = false;
      });
    } on DioException {
      if (mounted) setState(() => _loadingLimit = false);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _limitController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final name = _nameController.text.trim();
      final String budgetId;
      if (_isEditing) {
        final update = BudgetUpdateBuilder()
          ..name = name
          ..active = _active;
        await ref
            .read(budgetsApiProvider)
            .updateBudget(id: widget.editing!.id, budgetUpdate: update.build());
        budgetId = widget.editing!.id;
      } else {
        final store = BudgetStoreBuilder()
          ..name = name
          ..active = _active;
        final created = await ref
            .read(budgetsApiProvider)
            .storeBudget(budgetStore: store.build());
        budgetId = created.data!.data.id;
      }
      await _submitLimit(budgetId);
      ref.invalidate(budgetsProgressProvider);
      if (mounted) Navigator.of(context).pop();
    } on DioException catch (e) {
      setState(() => _error = FireflyException.fromDioException(e).message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  /// Applies the limit field against this month's budget-limit: creates one
  /// if the field has a value and none existed, updates it if one already
  /// did, or deletes the existing one if the field was cleared out.
  Future<void> _submitLimit(String budgetId) async {
    final text = _limitController.text.trim();
    final api = ref.read(budgetsApiProvider);
    final existing = _existingLimit;
    if (text.isEmpty) {
      if (existing != null) {
        await api.deleteBudgetLimit(id: budgetId, limitId: existing.id);
      }
      return;
    }
    if (existing != null) {
      final update = BudgetLimitUpdateBuilder()..amount = text;
      await api.updateBudgetLimit(
        id: budgetId,
        limitId: existing.id,
        budgetLimitUpdate: update.build(),
      );
    } else {
      final range = DatePeriod.monthToDate.range();
      final store = BudgetLimitStoreBuilder()
        ..budgetId = budgetId
        ..start = range.start.toDate()
        ..end = range.end.toDate()
        ..amount = text;
      await api.storeBudgetLimit(id: budgetId, budgetLimitStore: store.build());
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: colors.divider,
                      borderRadius: AppRadius.smallBorder,
                    ),
                  ),
                ),
                Text(
                  _isEditing ? 'Edit budget' : 'New budget',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: 'Name',
                  controller: _nameController,
                  autofocus: !_isEditing,
                  prefixIcon: const Icon(Icons.account_balance_wallet_outlined),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Required'
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: "This month's limit",
                  controller: _limitController,
                  enabled: !_loadingLimit,
                  hintText: _loadingLimit ? 'Loading…' : 'None',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  prefixIcon: const Icon(Icons.payments_outlined),
                  validator: (value) {
                    final text = (value ?? '').trim();
                    if (text.isEmpty) return null;
                    final amount = double.tryParse(text);
                    if (amount == null || amount <= 0) {
                      return 'Enter a valid amount';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: AppSpacing.sm),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Active'),
                  value: _active,
                  onChanged: (value) => setState(() => _active = value),
                ),
                if (_error != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(_error!, style: TextStyle(color: colors.expense)),
                ],
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: FilledButton(
                        onPressed: _submitting ? null : _submit,
                        child: _submitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                ),
                              )
                            : Text(_isEditing ? 'Save' : 'Add'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
