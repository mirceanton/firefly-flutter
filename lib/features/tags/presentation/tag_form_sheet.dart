import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../application/tags_providers.dart';

Future<void> showTagFormSheet(BuildContext context, {TagRead? editing}) {
  return showDialog<void>(
    context: context,
    builder: (context) => _TagFormDialog(editing: editing),
  );
}

class _TagFormDialog extends ConsumerStatefulWidget {
  const _TagFormDialog({this.editing});

  final TagRead? editing;

  @override
  ConsumerState<_TagFormDialog> createState() => _TagFormDialogState();
}

class _TagFormDialogState extends ConsumerState<_TagFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _tagController = TextEditingController(
    text: widget.editing?.attributes.tag ?? '',
  );
  late final _descriptionController = TextEditingController(
    text: widget.editing?.attributes.description ?? '',
  );
  bool _submitting = false;
  String? _error;

  bool get _isEditing => widget.editing != null;

  @override
  void dispose() {
    _tagController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final tag = _tagController.text.trim();
      final description = _descriptionController.text.trim();
      if (_isEditing) {
        final update = TagModelUpdateBuilder()
          ..tag = tag
          ..description = description;
        await ref
            .read(tagsApiProvider)
            .updateTag(
              tag: widget.editing!.attributes.tag,
              tagModelUpdate: update.build(),
            );
      } else {
        final store = TagModelStoreBuilder()
          ..tag = tag
          ..description = description;
        await ref.read(tagsApiProvider).storeTag(tagModelStore: store.build());
      }
      ref.invalidate(tagsListProvider);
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
      title: Text(_isEditing ? 'Edit tag' : 'New tag'),
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppTextField(
                label: 'Tag',
                controller: _tagController,
                autofocus: !_isEditing,
                prefixIcon: const Icon(Icons.label_outline),
                validator: (value) =>
                    (value == null || value.trim().isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: AppSpacing.lg),
              AppTextField(
                label: 'Description',
                controller: _descriptionController,
                prefixIcon: const Icon(Icons.notes_outlined),
                minLines: 1,
                maxLines: 3,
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
              : Text(_isEditing ? 'Save' : 'Add'),
        ),
      ],
    );
  }
}
