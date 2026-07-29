import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/firefly_api.dart';
import '../domain/item_icon.dart';

/// Reserved filename prefix marking an attachment as "the icon" for its
/// model, so we never mistake an unrelated user-added attachment (a
/// receipt, a document — Firefly's own web UI lets you attach those to
/// categories and tags too) for one of ours.
const _iconFilenamePrefix = 'icon.';
const _mdiFilename = 'icon.mdi';

/// Every attachment in the Firefly instance. The list endpoint has no
/// server-side filter by attachable model, so callers filter client-side —
/// fine at personal-finance scale. Cached for the session; mutations
/// invalidate it.
final allAttachmentsProvider = FutureProvider<List<AttachmentRead>>((
  ref,
) async {
  final api = ref.watch(attachmentsApiProvider);
  final all = <AttachmentRead>[];
  var page = 1;
  const pageSize = 200;
  while (true) {
    final response = await api.listAttachment(limit: pageSize, page: page);
    final items = response.data?.data.toList() ?? const [];
    all.addAll(items);
    if (items.length < pageSize || page > 20) break;
    page++;
  }
  return all;
});

/// The resolved icon for one category/tag, or null if it has none.
final itemIconProvider =
    FutureProvider.family<ItemIcon?, (AttachableType, String)>((
      ref,
      key,
    ) async {
      final (type, modelId) = key;
      final all = await ref.watch(allAttachmentsProvider.future);
      for (final attachment in all) {
        if (attachment.attributes.attachableType != type) continue;
        if (attachment.attributes.attachableId != modelId) continue;
        final filename = attachment.attributes.filename ?? '';
        if (!filename.startsWith(_iconFilenamePrefix)) continue;
        if (filename == _mdiFilename) {
          final mdiKey = attachment.attributes.title;
          if (mdiKey == null || mdiKey.isEmpty) continue;
          return MdiItemIcon(mdiKey);
        }
        return ImageItemIcon(attachment.id);
      }
      return null;
    });

/// Downloaded bytes for an uploaded icon image, cached by attachment id.
final itemIconImageBytesProvider = FutureProvider.family<Uint8List, String>((
  ref,
  attachmentId,
) async {
  final api = ref.watch(attachmentsApiProvider);
  final response = await api.downloadAttachment(id: attachmentId);
  return response.data ?? Uint8List(0);
});

Future<List<AttachmentRead>> _existingIconAttachments(
  WidgetRef ref,
  AttachableType type,
  String modelId,
) async {
  final all = await ref.read(allAttachmentsProvider.future);
  return all
      .where(
        (a) =>
            a.attributes.attachableType == type &&
            a.attributes.attachableId == modelId &&
            (a.attributes.filename ?? '').startsWith(_iconFilenamePrefix),
      )
      .toList();
}

Future<void> _deleteExistingIcon(
  WidgetRef ref,
  AttachableType type,
  String modelId,
) async {
  final existing = await _existingIconAttachments(ref, type, modelId);
  final api = ref.read(attachmentsApiProvider);
  for (final attachment in existing) {
    await api.deleteAttachment(id: attachment.id);
  }
}

String _extensionOf(String filename) {
  final dot = filename.lastIndexOf('.');
  return dot == -1 ? '.png' : filename.substring(dot).toLowerCase();
}

Future<void> setMdiItemIcon(
  WidgetRef ref, {
  required AttachableType type,
  required String modelId,
  required String mdiKey,
}) async {
  await _deleteExistingIcon(ref, type, modelId);
  final api = ref.read(attachmentsApiProvider);
  final store = AttachmentStoreBuilder()
    ..filename = _mdiFilename
    ..attachableType = type
    ..attachableId = modelId
    ..title = mdiKey;
  final created = await api.storeAttachment(attachmentStore: store.build());
  await api.uploadAttachment(
    id: created.data!.data.id,
    body: MultipartFile.fromBytes(utf8.encode(mdiKey), filename: _mdiFilename),
  );
  ref.invalidate(allAttachmentsProvider);
}

Future<void> setImageItemIcon(
  WidgetRef ref, {
  required AttachableType type,
  required String modelId,
  required Uint8List bytes,
  required String filename,
}) async {
  await _deleteExistingIcon(ref, type, modelId);
  final api = ref.read(attachmentsApiProvider);
  final iconFilename = 'icon${_extensionOf(filename)}';
  final store = AttachmentStoreBuilder()
    ..filename = iconFilename
    ..attachableType = type
    ..attachableId = modelId;
  final created = await api.storeAttachment(attachmentStore: store.build());
  await api.uploadAttachment(
    id: created.data!.data.id,
    body: MultipartFile.fromBytes(bytes, filename: iconFilename),
  );
  ref.invalidate(allAttachmentsProvider);
}

Future<void> clearItemIcon(
  WidgetRef ref, {
  required AttachableType type,
  required String modelId,
}) async {
  await _deleteExistingIcon(ref, type, modelId);
  ref.invalidate(allAttachmentsProvider);
}

/// Applies a form's [PendingIconChange] on submit — the only place these
/// mutations should be called from, so an icon is never touched until the
/// surrounding category/tag edit is actually saved.
Future<void> applyPendingIconChange(
  WidgetRef ref, {
  required PendingIconChange change,
  required AttachableType type,
  required String modelId,
}) async {
  switch (change) {
    case KeepIcon():
      return;
    case ClearIcon():
      await clearItemIcon(ref, type: type, modelId: modelId);
    case SetMdiIcon(:final mdiKey):
      await setMdiItemIcon(ref, type: type, modelId: modelId, mdiKey: mdiKey);
    case SetImageIcon(:final bytes, :final filename):
      await setImageItemIcon(
        ref,
        type: type,
        modelId: modelId,
        bytes: bytes,
        filename: filename,
      );
  }
}
