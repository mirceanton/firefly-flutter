import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/offline/offline_queue.dart';
import '../../../core/offline/offline_queue_entry.dart';

Future<void> showOfflineQueueSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => const _OfflineQueueSheet(),
  );
}

class _OfflineQueueSheet extends ConsumerWidget {
  const _OfflineQueueSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final entries = ref.watch(offlineQueueProvider).value ?? const [];
    final hasPending = entries.any((e) => !e.isFailed);

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) => Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    'Pending sync',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                TextButton(
                  onPressed: hasPending
                      ? () => ref.read(offlineQueueProvider.notifier).syncAll()
                      : null,
                  child: const Text('Sync now'),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: entries.isEmpty
                ? const Center(child: Text('Nothing queued.'))
                : ListView.separated(
                    controller: scrollController,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: entries.length,
                    separatorBuilder: (context, _) => const Divider(height: 1),
                    itemBuilder: (context, index) =>
                        _QueueEntryTile(entry: entries[index]),
                  ),
          ),
        ],
      ),
    );
  }
}

class _QueueEntryTile extends ConsumerWidget {
  const _QueueEntryTile({required this.entry});

  final OfflineQueueEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = Theme.of(context).colorScheme;
    return ListTile(
      leading: Icon(
        entry.isFailed ? Icons.error_outline : Icons.cloud_upload_outlined,
        color: entry.isFailed ? colorScheme.error : colorScheme.primary,
      ),
      title: Text(entry.summary),
      subtitle: Text(
        entry.isFailed
            ? entry.errorMessage!
            : 'Queued ${DateFormat.yMMMd().add_jm().format(entry.createdAt)}',
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: entry.isFailed ? TextStyle(color: colorScheme.error) : null,
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (entry.isFailed)
            IconButton(
              tooltip: 'Retry',
              icon: const Icon(Icons.refresh),
              onPressed: () =>
                  ref.read(offlineQueueProvider.notifier).retry(entry.id),
            ),
          IconButton(
            tooltip: 'Discard',
            icon: const Icon(Icons.delete_outline),
            onPressed: () =>
                ref.read(offlineQueueProvider.notifier).discard(entry.id),
          ),
        ],
      ),
    );
  }
}
