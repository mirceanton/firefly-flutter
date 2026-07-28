import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../application/categories_providers.dart';

Future<void> showCategoryFormSheet(
  BuildContext context, {
  CategoryRead? editing,
}) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => _CategoryFormSheet(editing: editing),
  );
}

class _CategoryFormSheet extends ConsumerStatefulWidget {
  const _CategoryFormSheet({this.editing});

  final CategoryRead? editing;

  @override
  ConsumerState<_CategoryFormSheet> createState() => _CategoryFormSheetState();
}

class _CategoryFormSheetState extends ConsumerState<_CategoryFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameController = TextEditingController(
    text: widget.editing?.attributes.name ?? '',
  );
  late final _notesController = TextEditingController(
    text: widget.editing?.attributes.notes ?? '',
  );
  bool _submitting = false;
  String? _error;

  bool get _isEditing => widget.editing != null;

  @override
  void dispose() {
    _nameController.dispose();
    _notesController.dispose();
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
      final notes = _notesController.text.trim();
      if (_isEditing) {
        final update = CategoryUpdateBuilder()
          ..name = name
          ..notes = notes;
        await ref
            .read(categoriesApiProvider)
            .updateCategory(
              id: widget.editing!.id,
              categoryUpdate: update.build(),
            );
      } else {
        final store = CategoryStoreBuilder()
          ..name = name
          ..notes = notes;
        await ref
            .read(categoriesApiProvider)
            .storeCategory(categoryStore: store.build());
      }
      ref.invalidate(categoriesListProvider);
      if (mounted) Navigator.of(context).pop();
    } on DioException catch (e) {
      setState(() => _error = FireflyException.fromDioException(e).message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _isEditing ? 'Edit category' : 'New category',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _nameController,
              autofocus: !_isEditing,
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              validator: (value) =>
                  (value == null || value.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Notes',
                prefixIcon: Icon(Icons.notes_outlined),
              ),
              minLines: 1,
              maxLines: 3,
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _submitting ? null : _submit,
              child: _submitting
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : Text(_isEditing ? 'Save changes' : 'Add category'),
            ),
          ],
        ),
      ),
    );
  }
}
