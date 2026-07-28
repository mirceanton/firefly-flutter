import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/widgets/async_value_view.dart';
import '../application/tags_providers.dart';
import 'tag_form_sheet.dart';

class TagsScreen extends ConsumerWidget {
  const TagsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tagsAsync = ref.watch(tagsListProvider);

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: 'tags-add',
        onPressed: () => showTagFormSheet(context),
        child: const Icon(Icons.add),
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.refresh(tagsListProvider.future),
        child: AsyncValueView(
          value: tagsAsync,
          onRetry: () => ref.invalidate(tagsListProvider),
          data: (tags) {
            if (tags.isEmpty) {
              return ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(child: Text('No tags yet.')),
                ],
              );
            }
            return ListView.builder(
              padding: const EdgeInsets.only(bottom: 80),
              itemCount: tags.length,
              itemBuilder: (context, index) => _TagTile(tag: tags[index]),
            );
          },
        ),
      ),
    );
  }
}

class _TagTile extends ConsumerWidget {
  const _TagTile({required this.tag});

  final TagRead tag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final description = tag.attributes.description;
    return ListTile(
      leading: const Icon(Icons.label_outline),
      title: Text(tag.attributes.tag),
      subtitle: (description != null && description.isNotEmpty)
          ? Text(description, maxLines: 1, overflow: TextOverflow.ellipsis)
          : null,
      trailing: IconButton(
        tooltip: 'Delete',
        icon: const Icon(Icons.delete_outline),
        onPressed: () => _delete(context, ref),
      ),
      onTap: () => showTagFormSheet(context, editing: tag),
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
