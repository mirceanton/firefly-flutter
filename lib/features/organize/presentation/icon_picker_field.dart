import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/mdi_icons.dart';
import '../application/item_icon_providers.dart';
import '../domain/item_icon.dart';
import 'icon_picker_sheet.dart';

/// A form row previewing the item's current-or-pending icon; tapping opens
/// [showIconPickerSheet] and reports the choice back via [onChanged]. Never
/// touches the network itself — see [PendingIconChange].
class IconPickerField extends ConsumerWidget {
  const IconPickerField({
    super.key,
    required this.persistedIcon,
    required this.pending,
    required this.fallbackIcon,
    required this.onChanged,
  });

  final ItemIcon? persistedIcon;
  final PendingIconChange pending;
  final IconData fallbackIcon;
  final ValueChanged<PendingIconChange> onChanged;

  bool get _hasIconAfterPending => switch (pending) {
    KeepIcon() => persistedIcon != null,
    ClearIcon() => false,
    SetMdiIcon() || SetImageIcon() => true,
  };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    return InkWell(
      borderRadius: AppRadius.mediumBorder,
      onTap: () async {
        final result = await showIconPickerSheet(
          context,
          hasCurrentIcon: _hasIconAfterPending,
        );
        if (result != null) onChanged(result);
      },
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          border: Border.all(color: colors.divider),
          borderRadius: AppRadius.mediumBorder,
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: AppRadius.smallBorder,
              child: SizedBox(
                width: 36,
                height: 36,
                child: _preview(context, ref),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                'Icon',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: colors.text.withValues(alpha: 0.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _preview(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    Widget mdi(String key) {
      final data = mdiIconData(key);
      return Container(
        color: colors.surface,
        alignment: Alignment.center,
        child: Icon(data ?? fallbackIcon, color: colors.text),
      );
    }

    Widget fallback() => Container(
      color: colors.surface,
      alignment: Alignment.center,
      child: Icon(fallbackIcon, color: colors.text.withValues(alpha: 0.4)),
    );

    switch (pending) {
      case KeepIcon():
        final icon = persistedIcon;
        if (icon is MdiItemIcon) return mdi(icon.mdiKey);
        if (icon is ImageItemIcon) {
          final bytes = ref
              .watch(itemIconImageBytesProvider(icon.attachmentId))
              .value;
          return bytes == null || bytes.isEmpty
              ? Container(color: colors.surface)
              : Image.memory(bytes, fit: BoxFit.cover);
        }
        return fallback();
      case ClearIcon():
        return fallback();
      case SetMdiIcon(:final mdiKey):
        return mdi(mdiKey);
      case SetImageIcon(:final bytes):
        return Image.memory(bytes, fit: BoxFit.cover);
    }
  }
}
