import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/markdown_edit_field.dart';
import '../../organize/application/item_icon_providers.dart';
import '../../organize/domain/item_icon.dart';
import '../../organize/presentation/icon_picker_field.dart';
import '../application/categories_providers.dart';

Future<void> showCategoryFormSheet(
  BuildContext context, {
  CategoryRead? editing,
}) {
  return showModalBottomSheet<void>(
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
  ItemIcon? _persistedIcon;
  PendingIconChange _iconChange = const KeepIcon();

  bool get _isEditing => widget.editing != null;

  @override
  void initState() {
    super.initState();
    final editing = widget.editing;
    if (editing != null) {
      ref
          .read(itemIconProvider((AttachableType.category, editing.id)).future)
          .then((icon) {
            if (mounted) setState(() => _persistedIcon = icon);
          });
    }
  }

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
      final String categoryId;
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
        categoryId = widget.editing!.id;
      } else {
        final store = CategoryStoreBuilder()
          ..name = name
          ..notes = notes;
        final created = await ref
            .read(categoriesApiProvider)
            .storeCategory(categoryStore: store.build());
        categoryId = created.data!.data.id;
      }
      await applyPendingIconChange(
        ref,
        change: _iconChange,
        type: AttachableType.category,
        modelId: categoryId,
      );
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
                  _isEditing ? 'Edit category' : 'New category',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: 'Name',
                  controller: _nameController,
                  autofocus: !_isEditing,
                  prefixIcon: const Icon(Icons.category_outlined),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Required'
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                IconPickerField(
                  persistedIcon: _persistedIcon,
                  pending: _iconChange,
                  fallbackIcon: Icons.folder_outlined,
                  onChanged: (change) => setState(() => _iconChange = change),
                ),
                const SizedBox(height: AppSpacing.lg),
                MarkdownEditField(
                  controller: _notesController,
                  label: 'Description',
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
