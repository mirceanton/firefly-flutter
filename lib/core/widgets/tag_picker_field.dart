import 'dart:async';

import 'package:flutter/material.dart';

/// Multi-select chip input for tags, with debounced suggestions from
/// existing tags. Firefly creates tags on the fly from whatever names are
/// sent with a transaction, so there is no separate "create tag" step here —
/// typing a new name and submitting it is enough.
class TagPickerField extends StatefulWidget {
  const TagPickerField({
    super.key,
    required this.selectedTags,
    required this.onChanged,
    required this.suggestionsFetcher,
  });

  final List<String> selectedTags;
  final ValueChanged<List<String>> onChanged;
  final Future<List<String>> Function(String query) suggestionsFetcher;

  @override
  State<TagPickerField> createState() => _TagPickerFieldState();
}

class _TagPickerFieldState extends State<TagPickerField> {
  final _controller = TextEditingController();
  Timer? _debounce;
  List<String> _suggestions = [];

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _addTag(String raw) {
    final tag = raw.trim();
    if (tag.isEmpty) return;
    if (widget.selectedTags.any((t) => t.toLowerCase() == tag.toLowerCase())) {
      _controller.clear();
      setState(() => _suggestions = []);
      return;
    }
    widget.onChanged([...widget.selectedTags, tag]);
    _controller.clear();
    setState(() => _suggestions = []);
  }

  void _removeTag(String tag) {
    widget.onChanged(widget.selectedTags.where((t) => t != tag).toList());
  }

  void _onChanged(String text) {
    if (text.endsWith(',')) {
      _addTag(text.substring(0, text.length - 1));
      return;
    }
    _debounce?.cancel();
    if (text.trim().isEmpty) {
      setState(() => _suggestions = []);
      return;
    }
    _debounce = Timer(const Duration(milliseconds: 300), () async {
      final results = await widget.suggestionsFetcher(text);
      if (mounted) setState(() => _suggestions = results);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.selectedTags.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (final tag in widget.selectedTags)
                  Chip(
                    label: Text(tag),
                    onDeleted: () => _removeTag(tag),
                  ),
              ],
            ),
          ),
        TextField(
          controller: _controller,
          decoration: const InputDecoration(
            labelText: 'Tags',
            hintText: 'Type and press enter to add',
            prefixIcon: Icon(Icons.label_outline),
          ),
          onChanged: _onChanged,
          onSubmitted: _addTag,
        ),
        if (_suggestions.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            constraints: const BoxConstraints(maxHeight: 160),
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).dividerColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              children: [
                for (final suggestion in _suggestions)
                  ListTile(
                    dense: true,
                    title: Text(suggestion),
                    onTap: () => _addTag(suggestion),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
