import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/async_value_view.dart';
import '../../../core/widgets/searchable_alphabet_list.dart';
import '../../organize/presentation/item_icon_badge.dart';
import '../application/categories_providers.dart';
import 'category_form_sheet.dart';

class CategoriesScreen extends ConsumerWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoriesAsync = ref.watch(categoriesListProvider);

    return RefreshIndicator(
      onRefresh: () => ref.refresh(categoriesListProvider.future),
      child: AsyncValueView(
        value: categoriesAsync,
        onRetry: () => ref.invalidate(categoriesListProvider),
        data: (categories) {
          return SearchableAlphabetList<CategoryRead>(
            items: categories,
            labelOf: (category) => category.attributes.name,
            tileBuilder: (context, category) =>
                _CategoryTile(category: category),
            searchHint: 'Search categories',
            emptyLabel: 'No categories yet.',
            noResultsLabel: 'No categories match your search.',
          );
        },
      ),
    );
  }
}

enum _CategoryAction { edit, delete }

class _CategoryTile extends ConsumerWidget {
  const _CategoryTile({required this.category});

  final CategoryRead category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final notes = category.attributes.notes;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Material(
        color: colors.surface,
        borderRadius: AppRadius.mediumBorder,
        child: InkWell(
          borderRadius: AppRadius.mediumBorder,
          onTap: () => context.push('/organize/categories/${category.id}'),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                ItemIconBadge(
                  type: AttachableType.category,
                  modelId: category.id,
                  fallbackIcon: Icons.folder_outlined,
                  tint: colors.income,
                  tintBg: colors.incomeTint,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        category.attributes.name,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      if (notes != null && notes.isNotEmpty)
                        Text(
                          notes,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
                PopupMenuButton<_CategoryAction>(
                  tooltip: 'More',
                  icon: Icon(
                    Icons.more_vert,
                    color: colors.text.withValues(alpha: 0.6),
                  ),
                  onSelected: (action) {
                    switch (action) {
                      case _CategoryAction.edit:
                        showCategoryFormSheet(context, editing: category);
                      case _CategoryAction.delete:
                        _delete(context, ref);
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(
                      value: _CategoryAction.edit,
                      child: Text('Edit'),
                    ),
                    PopupMenuItem(
                      value: _CategoryAction.delete,
                      child: Text('Delete'),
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

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${category.attributes.name}"?'),
        content: const Text(
          'Transactions using this category will become uncategorized. This cannot be undone.',
        ),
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

    try {
      await ref.read(categoriesApiProvider).deleteCategory(id: category.id);
      ref.invalidate(categoriesListProvider);
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}
