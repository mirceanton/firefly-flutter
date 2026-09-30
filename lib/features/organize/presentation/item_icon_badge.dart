import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/utils/mdi_icons.dart';
import '../application/item_icon_providers.dart';
import '../domain/item_icon.dart';

/// The small tinted square shown next to a category/tag's name — resolves
/// to a custom MDI glyph or uploaded image if one is set, falling back to
/// [fallbackIcon] otherwise. Reads straight from cache (`.value`) rather
/// than showing a loading spinner, so a list of many tiles doesn't flicker
/// while icons resolve — each just silently upgrades once ready.
class ItemIconBadge extends ConsumerWidget {
  const ItemIconBadge({
    super.key,
    required this.type,
    required this.modelId,
    required this.fallbackIcon,
    required this.tint,
    required this.tintBg,
    this.size = 34,
  });

  final AttachableType type;
  final String modelId;
  final IconData fallbackIcon;
  final Color tint;
  final Color tintBg;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final icon = ref.watch(itemIconProvider((type, modelId))).value;

    if (icon is ImageItemIcon) {
      return _ImageBadge(attachmentId: icon.attachmentId, size: size);
    }

    final mdiData = icon is MdiItemIcon ? mdiIconData(icon.mdiKey) : null;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: tintBg,
        borderRadius: AppRadius.mediumBorder,
      ),
      child: Icon(mdiData ?? fallbackIcon, color: tint, size: size * 0.53),
    );
  }
}

class _ImageBadge extends ConsumerWidget {
  const _ImageBadge({required this.attachmentId, required this.size});

  final String attachmentId;
  final double size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bytes = ref.watch(itemIconImageBytesProvider(attachmentId)).value;
    return ClipRRect(
      borderRadius: AppRadius.mediumBorder,
      child: bytes == null || bytes.isEmpty
          ? Container(width: size, height: size, color: Colors.black12)
          : Image.memory(bytes, width: size, height: size, fit: BoxFit.cover),
    );
  }
}
