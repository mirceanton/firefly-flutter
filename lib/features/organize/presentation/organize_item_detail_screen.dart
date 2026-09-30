import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../categories/application/categories_providers.dart';
import '../../categories/presentation/category_form_sheet.dart';
import '../../tags/application/tags_providers.dart';
import '../../tags/presentation/tag_form_sheet.dart';
import '../application/organize_detail_providers.dart';
import 'detail_scaffold.dart';

enum OrganizeItemType { category, tag, uncategorized }

/// Routes to the category-, tag-, or uncategorized-specific body — all
/// three share the same layout (period-scoped spending chart +
/// date-grouped transaction list) via [DetailScaffold], differing only in
/// how they fetch the item and its transactions, and how a matching split
/// is identified. For [OrganizeItemType.uncategorized], [identifier] is
/// 'income' or 'expense' (which direction's uncategorized total was tapped
/// on Reports).
class OrganizeItemDetailScreen extends StatelessWidget {
  const OrganizeItemDetailScreen({
    super.key,
    required this.type,
    required this.identifier,
  });

  final OrganizeItemType type;
  final String identifier;

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case OrganizeItemType.category:
        return _CategoryDetailScreen(categoryId: identifier);
      case OrganizeItemType.tag:
        return _TagDetailScreen(tagName: identifier);
      case OrganizeItemType.uncategorized:
        return _UncategorizedDetailScreen(
          transactionType: identifier == 'income'
              ? TransactionTypeProperty.deposit
              : TransactionTypeProperty.withdrawal,
        );
    }
  }
}

class _CategoryDetailScreen extends ConsumerWidget {
  const _CategoryDetailScreen({required this.categoryId});

  final String categoryId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryAsync = ref.watch(categoryByIdProvider(categoryId));
    final transactionsAsync = ref.watch(
      categoryTransactionsProvider(categoryId),
    );
    final category = categoryAsync.value;

    return DetailScaffold(
      title: category?.attributes.name ?? 'Category',
      iconType: AttachableType.category,
      iconModelId: categoryId,
      iconFallback: Icons.folder_outlined,
      iconTint: context.colors.income,
      iconTintBg: context.colors.incomeTint,
      transactionsAsync: transactionsAsync,
      matches: (split) => split.categoryId == categoryId,
      emptyLabel: 'No transactions for this category in this period.',
      onRefresh: () async {
        ref.invalidate(categoryByIdProvider(categoryId));
        ref.invalidate(categoryTransactionsProvider(categoryId));
      },
      onEdit: category == null
          ? null
          : () async {
              await showCategoryFormSheet(context, editing: category);
              ref.invalidate(categoryByIdProvider(categoryId));
              ref.invalidate(categoryTransactionsProvider(categoryId));
            },
      onDelete: category == null ? null : () => _delete(context, ref, category),
    );
  }

  Future<void> _delete(
    BuildContext context,
    WidgetRef ref,
    CategoryRead category,
  ) async {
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
      if (context.mounted) context.go('/organize');
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}

class _TagDetailScreen extends ConsumerWidget {
  const _TagDetailScreen({required this.tagName});

  final String tagName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagAsync = ref.watch(tagByNameProvider(tagName));
    final transactionsAsync = ref.watch(tagTransactionsProvider(tagName));
    final tag = tagAsync.value;

    return DetailScaffold(
      title: tag?.attributes.tag ?? 'Tag',
      iconType: AttachableType.tag,
      iconModelId: tag?.id,
      iconFallback: Icons.label_outline,
      iconTint: context.colors.transfer,
      iconTintBg: context.colors.transferTint,
      transactionsAsync: transactionsAsync,
      matches: (split) => split.tags?.contains(tagName) ?? false,
      emptyLabel: 'No transactions for this tag in this period.',
      onRefresh: () async {
        ref.invalidate(tagByNameProvider(tagName));
        ref.invalidate(tagTransactionsProvider(tagName));
      },
      onEdit: tag == null
          ? null
          : () async {
              await showTagFormSheet(context, editing: tag);
              ref.invalidate(tagByNameProvider(tagName));
              ref.invalidate(tagTransactionsProvider(tagName));
            },
      onDelete: tag == null ? null : () => _delete(context, ref, tag),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref, TagRead tag) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete "${tag.attributes.tag}"?'),
        content: const Text(
          'It will be removed from any transactions using it. This cannot be undone.',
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
      await ref.read(tagsApiProvider).deleteTag(tag: tag.attributes.tag);
      ref.invalidate(tagsListProvider);
      if (context.mounted) context.go('/organize');
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}

/// There's no category/tag to edit, delete, or show an icon for here — just
/// the period-scoped chart + transaction list for whichever splits have no
/// category at all.
class _UncategorizedDetailScreen extends ConsumerWidget {
  const _UncategorizedDetailScreen({required this.transactionType});

  final TransactionTypeProperty transactionType;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final transactionsAsync = ref.watch(
      uncategorizedTransactionsProvider(transactionType),
    );

    return DetailScaffold(
      title: 'Uncategorized',
      iconType: AttachableType.category,
      iconModelId: null,
      iconFallback: Icons.folder_off_outlined,
      iconTint: Colors.transparent,
      iconTintBg: Colors.transparent,
      transactionsAsync: transactionsAsync,
      matches: (split) =>
          split.type == transactionType && split.categoryId == null,
      emptyLabel: 'No uncategorized transactions in this period.',
      onRefresh: () async =>
          ref.invalidate(uncategorizedTransactionsProvider(transactionType)),
      onEdit: null,
      onDelete: null,
    );
  }
}
