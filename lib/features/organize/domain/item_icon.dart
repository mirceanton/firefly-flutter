import 'dart:typed_data';

/// The icon currently attached to a category/tag, resolved from Firefly's
/// attachment list (see `item_icon_providers.dart`) — either a Material
/// Design Icons glyph or a user-uploaded image.
sealed class ItemIcon {
  const ItemIcon();
}

class MdiItemIcon extends ItemIcon {
  const MdiItemIcon(this.mdiKey);

  final String mdiKey;
}

class ImageItemIcon extends ItemIcon {
  const ImageItemIcon(this.attachmentId);

  final String attachmentId;
}

/// An in-progress edit-form choice for an item's icon, applied to Firefly
/// only on submit — so picking an icon and then cancelling the form never
/// uploads or deletes anything.
sealed class PendingIconChange {
  const PendingIconChange();
}

class KeepIcon extends PendingIconChange {
  const KeepIcon();
}

class ClearIcon extends PendingIconChange {
  const ClearIcon();
}

class SetMdiIcon extends PendingIconChange {
  const SetMdiIcon(this.mdiKey);

  final String mdiKey;
}

class SetImageIcon extends PendingIconChange {
  const SetImageIcon(this.bytes, this.filename);

  final Uint8List bytes;
  final String filename;
}
