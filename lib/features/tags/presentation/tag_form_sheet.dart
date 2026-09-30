import 'package:dio/dio.dart';
import 'package:firefly_api_client/firefly_api_client.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/network/firefly_api.dart';
import '../../../core/network/firefly_exception.dart';
import '../../../core/theme/design_tokens.dart';
import '../../../core/theme/firefly_colors.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/markdown_edit_field.dart';
import '../../organize/application/item_icon_providers.dart';
import '../../organize/domain/item_icon.dart';
import '../../organize/presentation/icon_picker_field.dart';
import '../application/tags_providers.dart';

Future<void> showTagFormSheet(BuildContext context, {TagRead? editing}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (context) => _TagFormSheet(editing: editing),
  );
}

class _TagFormSheet extends ConsumerStatefulWidget {
  const _TagFormSheet({this.editing});

  final TagRead? editing;

  @override
  ConsumerState<_TagFormSheet> createState() => _TagFormSheetState();
}

class _TagFormSheetState extends ConsumerState<_TagFormSheet> {
  // Firefly doesn't validate the zoom level's range beyond "required when
  // latitude is present" — we don't render a map, so any fixed value works.
  static const _defaultZoomLevel = 14;

  final _formKey = GlobalKey<FormState>();
  late final _tagController = TextEditingController(
    text: widget.editing?.attributes.tag ?? '',
  );
  late final _descriptionController = TextEditingController(
    text: widget.editing?.attributes.description ?? '',
  );
  late final _latController = TextEditingController(
    text: widget.editing?.attributes.latitude?.toString() ?? '',
  );
  late final _lngController = TextEditingController(
    text: widget.editing?.attributes.longitude?.toString() ?? '',
  );
  late DateTime? _date = widget.editing?.attributes.date?.toDateTime();
  late final _dateController = TextEditingController(text: _formatDate(_date));

  static String _formatDate(DateTime? date) =>
      date == null ? '' : DateFormat.yMMMd().format(date);
  bool _submitting = false;
  String? _error;
  ItemIcon? _persistedIcon;
  PendingIconChange _iconChange = const KeepIcon();

  bool get _isEditing => widget.editing != null;

  @override
  void initState() {
    super.initState();
    final editing = widget.editing;
    if (editing != null) {
      ref.read(itemIconProvider((AttachableType.tag, editing.id)).future).then((
        icon,
      ) {
        if (mounted) setState(() => _persistedIcon = icon);
      });
    }
  }

  @override
  void dispose() {
    _tagController.dispose();
    _descriptionController.dispose();
    _latController.dispose();
    _lngController.dispose();
    _dateController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? DateTime.now(),
      firstDate: DateTime(DateTime.now().year - 10),
      lastDate: DateTime(DateTime.now().year + 10),
    );
    if (picked != null) {
      setState(() {
        _date = picked;
        _dateController.text = _formatDate(_date);
      });
    }
  }

  void _clearDate() {
    setState(() {
      _date = null;
      _dateController.text = '';
    });
  }

  double? _parseCoord(String text) {
    final trimmed = text.trim();
    return trimmed.isEmpty ? null : double.tryParse(trimmed);
  }

  String? _coordinateValidator(String? value) {
    final text = (value ?? '').trim();
    if (text.isNotEmpty && double.tryParse(text) == null) return 'Invalid';
    final hasLat = _latController.text.trim().isNotEmpty;
    final hasLng = _lngController.text.trim().isNotEmpty;
    if (hasLat != hasLng) return 'Set both, or neither';
    return null;
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final tag = _tagController.text.trim();
      final description = _descriptionController.text.trim();
      final latitude = _parseCoord(_latController.text);
      final longitude = _parseCoord(_lngController.text);
      // Firefly requires latitude and longitude together (both or neither —
      // enforced by _coordinateValidator below) and a zoom_level whenever
      // latitude is set. We don't render a map, so the exact value is
      // arbitrary; it only exists to satisfy that constraint.
      final zoomLevel = latitude == null ? null : _defaultZoomLevel;
      final String tagId;
      if (_isEditing) {
        final update = TagModelUpdateBuilder()
          ..tag = tag
          ..description = description
          ..date = _date?.toDate()
          ..latitude = latitude
          ..longitude = longitude
          ..zoomLevel = zoomLevel;
        await ref
            .read(tagsApiProvider)
            .updateTag(
              tag: widget.editing!.attributes.tag,
              tagModelUpdate: update.build(),
            );
        tagId = widget.editing!.id;
      } else {
        final store = TagModelStoreBuilder()
          ..tag = tag
          ..description = description
          ..date = _date?.toDate()
          ..latitude = latitude
          ..longitude = longitude
          ..zoomLevel = zoomLevel;
        final created = await ref
            .read(tagsApiProvider)
            .storeTag(tagModelStore: store.build());
        tagId = created.data!.data.id;
      }
      await applyPendingIconChange(
        ref,
        change: _iconChange,
        type: AttachableType.tag,
        modelId: tagId,
      );
      ref.invalidate(tagsListProvider);
      if (mounted) Navigator.of(context).pop();
    } on DioException catch (e) {
      setState(() => _error = FireflyException.fromDioException(e).message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: AppSpacing.lg),
                    decoration: BoxDecoration(
                      color: colors.divider,
                      borderRadius: AppRadius.smallBorder,
                    ),
                  ),
                ),
                Text(
                  _isEditing ? 'Edit tag' : 'New tag',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: 'Tag',
                  controller: _tagController,
                  autofocus: !_isEditing,
                  prefixIcon: const Icon(Icons.label_outline),
                  validator: (value) => (value == null || value.trim().isEmpty)
                      ? 'Required'
                      : null,
                ),
                const SizedBox(height: AppSpacing.lg),
                AppTextField(
                  label: 'Date',
                  readOnly: true,
                  controller: _dateController,
                  hintText: 'None',
                  prefixIcon: const Icon(Icons.event_outlined),
                  onTap: _pickDate,
                  suffixIcon: _date == null
                      ? null
                      : IconButton(
                          tooltip: 'Clear date',
                          icon: const Icon(Icons.close, size: 18),
                          onPressed: _clearDate,
                        ),
                ),
                const SizedBox(height: AppSpacing.lg),
                IconPickerField(
                  persistedIcon: _persistedIcon,
                  pending: _iconChange,
                  fallbackIcon: Icons.label_outline,
                  onChanged: (change) => setState(() => _iconChange = change),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  'LOCATION (OPTIONAL)',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: AppTextField(
                        label: 'Latitude',
                        controller: _latController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        validator: _coordinateValidator,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: AppTextField(
                        label: 'Longitude',
                        controller: _lngController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        validator: _coordinateValidator,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                MarkdownEditField(
                  controller: _descriptionController,
                  label: 'Description',
                ),
                if (_error != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(_error!, style: TextStyle(color: colors.expense)),
                ],
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _submitting
                            ? null
                            : () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: FilledButton(
                        onPressed: _submitting ? null : _submit,
                        child: _submitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2.5,
                                ),
                              )
                            : Text(_isEditing ? 'Save' : 'Add'),
                      ),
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
}
