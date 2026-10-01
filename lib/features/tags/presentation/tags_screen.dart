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
import '../application/tags_providers.dart';
import 'tag_form_sheet.dart';

class TagsScreen extends ConsumerWidget {
  const TagsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagsAsync = ref.watch(tagsListProvider);

    return RefreshIndicator(
      onRefresh: () => ref.refresh(tagsListProvider.future),
      child: AsyncValueView(
        value: tagsAsync,
        onRetry: () => ref.invalidate(tagsListProvider),
        data: (tags) {
          return SearchableAlphabetList<TagRead>(
            items: tags,
            labelOf: (tag) => tag.attributes.tag,
            tileBuilder: (context, tag) => _TagTile(tag: tag),
            searchHint: 'Search tags',
            emptyLabel: 'No tags yet.',
            noResultsLabel: 'No tags match your search.',
          );
        },
      ),
    );
  }
}

enum _TagAction { edit, delete }

class _TagTile extends ConsumerWidget {
  const _TagTile({required this.tag});

  final TagRead tag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final description = tag.attributes.description;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Material(
        color: colors.surface,
        borderRadius: AppRadius.mediumBorder,
        child: InkWell(
          borderRadius: AppRadius.mediumBorder,
          onTap: () => context.push(
            '/organize/tags/${Uri.encodeComponent(tag.attributes.tag)}',
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Row(
              children: [
                ItemIconBadge(
                  type: AttachableType.tag,
                  modelId: tag.id,
                  fallbackIcon: Icons.label_outline,
                  tint: colors.transfer,
                  tintBg: colors.transferTint,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tag.attributes.tag,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      if (description != null && description.isNotEmpty)
                        Text(
                          description,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                    ],
                  ),
                ),
                PopupMenuButton<_TagAction>(
                  tooltip: 'More',
                  icon: Icon(
                    Icons.more_vert,
                    color: colors.text.withValues(alpha: 0.6),
                  ),
                  onSelected: (action) {
                    switch (action) {
                      case _TagAction.edit:
                        showTagFormSheet(context, editing: tag);
                      case _TagAction.delete:
                        _delete(context, ref);
                    }
                  },
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: _TagAction.edit, child: Text('Edit')),
                    PopupMenuItem(
                      value: _TagAction.delete,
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
    } on DioException catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(FireflyException.fromDioException(e).message)),
        );
      }
    }
  }
}
