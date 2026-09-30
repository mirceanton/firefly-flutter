import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/providers/ledger_revision_provider.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_text_field.dart';

Future<void> showAccountFormDialog(
  BuildContext context, {
  AccountRead? editing,
}) {
  return showDialog<void>(
    context: context,
    builder: (context) => _AccountFormDialog(editing: editing),
  );
}

const _roleLabels = {
  AccountRoleProperty.defaultAsset: 'Default account',
  AccountRoleProperty.savingAsset: 'Savings',
  AccountRoleProperty.sharedAsset: 'Shared',
  AccountRoleProperty.ccAsset: 'Credit card',
  AccountRoleProperty.cashWalletAsset: 'Cash wallet',
};

class _AccountFormDialog extends ConsumerStatefulWidget {
  const _AccountFormDialog({this.editing});

  final AccountRead? editing;

  @override
  ConsumerState<_AccountFormDialog> createState() => _AccountFormDialogState();
}

class _AccountFormDialogState extends ConsumerState<_AccountFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(
    text: widget.editing?.attributes.name ?? '',
  );
  late final _balanceController = TextEditingController(
    text: widget.editing?.attributes.openingBalance ?? '0',
  );
  late AccountRoleProperty _role =
      widget.editing?.attributes.accountRole ??
      AccountRoleProperty.defaultAsset;
  bool _submitting = false;
  String? _error;

  bool get _isEditing => widget.editing != null;

  @override
  void dispose() {
    _nameController.dispose();
    _balanceController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final balance = _balanceController.text.trim().isEmpty
          ? '0'
          : _balanceController.text.trim();
      if (_isEditing) {
        final update = AccountUpdateBuilder()
          ..name = _nameController.text.trim()
          ..accountRole = _role
          ..openingBalance = balance
          // Firefly requires this whenever opening_balance is present, even
          // when the balance is "0".
          ..openingBalanceDate = DateTime.now().toUtc();
        await ref
            .read(accountsApiProvider)
            .updateAccount(
              id: widget.editing!.id,
              accountUpdate: update.build(),
            );
      } else {
        final store = AccountStoreBuilder()
          ..name = _nameController.text.trim()
          ..type = ShortAccountTypeProperty.asset
          ..accountRole = _role
          ..openingBalance = balance
          ..openingBalanceDate = DateTime.now().toUtc();
        await ref
            .read(accountsApiProvider)
            .storeAccount(accountStore: store.build());
      }
      ref.read(ledgerRevisionProvider.notifier).bump();
      if (mounted) Navigator.of(context).pop();
    } on DioException catch (e) {
      setState(() => _error = FireflyException.fromDioException(e).message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AlertDialog(
      title: Text(_isEditing ? 'Edit account' : 'New account'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: 'Name',
                controller: _nameController,
                autofocus: true,
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Type',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.text.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              DropdownButtonFormField<AccountRoleProperty>(
                initialValue: _role,
                items: [
                  for (final entry in _roleLabels.entries)
                    DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value),
                    ),
                ],
                onChanged: (value) {
                  if (value != null) setState(() => _role = value);
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                label: 'Starting balance',
                controller: _balanceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                prefixIcon: Icon(
                  Icons.account_balance_wallet_outlined,
                  size: 18,
                  color: colors.text.withValues(alpha: 0.6),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) return null;
                  if (double.tryParse(value.trim()) == null) {
                    return 'Enter a valid number';
                  }
                  return null;
                },
              ),
              if (_error != null) ...[
                const SizedBox(height: AppSpacing.md),
                Text(_error!, style: TextStyle(color: colors.expense)),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: _submitting ? null : () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: _submitting ? null : _submit,
          child: _submitting
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2.5),
                )
              : Text(_isEditing ? 'Save' : 'Create'),
        ),
      ],
    );
  }
}
