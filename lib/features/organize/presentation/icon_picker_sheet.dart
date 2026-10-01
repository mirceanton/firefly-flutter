import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/utils/mdi_icons.dart';
import '../../../core/widgets/app_segmented_control.dart';
import '../domain/item_icon.dart';

/// A modest curated starting grid so the picker isn't just a blank "type to
/// search" box — covers common personal-finance categories/tags. The full
/// ~7300-icon set is one search away.
const _curatedMdiKeys = [
  'cart',
  'food',
  'silverwareForkKnife',
  'coffee',
  'car',
  'gasStation',
  'carWash',
  'bus',
  'train',
  'airplane',
  'home',
  'lightningBolt',
  'water',
  'wifi',
  'cellphone',
  'hospital',
  'pill',
  'heart',
  'dumbbell',
  'gift',
  'partyPopper',
  'movieOpen',
  'musicNote',
  'bookOpenVariant',
  'schoolOutline',
  'tshirtCrew',
  'bagPersonal',
  'shopping',
  'washingMachine',
  'paw',
  'wallet',
  'cash',
  'cash100',
  'creditCard',
  'piggyBank',
  'receipt',
];

enum _PickerTab { icon, photo }

/// Opens a picker returning the user's choice as a [PendingIconChange] — the
/// caller applies it on form submit, nothing is uploaded here.
Future<PendingIconChange?> showIconPickerSheet(
  BuildContext context, {
  required bool hasCurrentIcon,
}) {
  return showModalBottomSheet<PendingIconChange>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _IconPickerSheet(hasCurrentIcon: hasCurrentIcon),
  );
}

class _IconPickerSheet extends StatefulWidget {
  const _IconPickerSheet({required this.hasCurrentIcon});

  final bool hasCurrentIcon;

  @override
  State<_IconPickerSheet> createState() => _IconPickerSheetState();
}

class _IconPickerSheetState extends State<_IconPickerSheet> {
  _PickerTab _tab = _PickerTab.icon;
  final _searchController = TextEditingController();
  String _query = '';
  bool _pickingImage = false;
  String? _imageError;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    setState(() {
      _pickingImage = true;
      _imageError = null;
    });
    try {
      final picked = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        maxWidth: 512,
        maxHeight: 512,
      );
      if (picked == null) return;
      final bytes = await picked.readAsBytes();
      if (mounted) {
        Navigator.of(context).pop(SetImageIcon(bytes, picked.name));
      }
    } catch (e) {
      setState(() => _imageError = 'Could not read that image.');
    } finally {
      if (mounted) setState(() => _pickingImage = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final query = _query.trim().toLowerCase();
    final keys = query.isEmpty
        ? _curatedMdiKeys
        : mdiIcons.keys
              .where((k) => k.toLowerCase().contains(query))
              .take(200)
              .toList();

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.75,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.lg,
                  AppSpacing.sm,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Choose icon',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    if (widget.hasCurrentIcon)
                      TextButton(
                        onPressed: () =>
                            Navigator.of(context).pop(const ClearIcon()),
                        child: const Text('Remove'),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                child: AppSegmentedControl<_PickerTab>(
                  selected: _tab,
                  segments: const [
                    AppSegment(
                      value: _PickerTab.icon,
                      label: 'Icon',
                      icon: Icons.category_outlined,
                    ),
                    AppSegment(
                      value: _PickerTab.photo,
                      label: 'Photo',
                      icon: Icons.image_outlined,
                    ),
                  ],
                  onChanged: (tab) => setState(() => _tab = tab),
                ),
              ),
              Expanded(
                child: _tab == _PickerTab.icon
                    ? Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            child: TextField(
                              controller: _searchController,
                              onChanged: (v) => setState(() => _query = v),
                              decoration: InputDecoration(
                                hintText: 'Search icons',
                                prefixIcon: Icon(
                                  Icons.search,
                                  color: colors.text.withValues(alpha: 0.6),
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            child: GridView.builder(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.lg,
                              ),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 5,
                                    mainAxisSpacing: AppSpacing.sm,
                                    crossAxisSpacing: AppSpacing.sm,
                                  ),
                              itemCount: keys.length,
                              itemBuilder: (context, index) {
                                final key = keys[index];
                                final data = mdiIconData(key);
                                if (data == null) return const SizedBox();
                                return Material(
                                  color: colors.surface,
                                  borderRadius: AppRadius.mediumBorder,
                                  child: InkWell(
                                    borderRadius: AppRadius.mediumBorder,
                                    onTap: () => Navigator.of(
                                      context,
                                    ).pop(SetMdiIcon(key)),
                                    child: Icon(data, color: colors.text),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      )
                    : Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_photo_alternate_outlined,
                              size: 48,
                              color: colors.text.withValues(alpha: 0.4),
                            ),
                            const SizedBox(height: AppSpacing.lg),
                            FilledButton.icon(
                              onPressed: _pickingImage ? null : _pickImage,
                              icon: _pickingImage
                                  ? const SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Icon(Icons.upload_outlined),
                              label: const Text('Choose a photo'),
                            ),
                            if (_imageError != null) ...[
                              const SizedBox(height: AppSpacing.md),
                              Text(
                                _imageError!,
                                style: TextStyle(color: colors.expense),
                              ),
                            ],
                          ],
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
