import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// A text field backed by an async, debounced search (Firefly's
/// autocomplete/search endpoints), showing matches in an inline list below
/// the field rather than a floating overlay — simpler and more predictable
/// across web and mobile than [Autocomplete].
class SearchPickerField<T> extends StatefulWidget {
  const SearchPickerField({
    super.key,
    required this.label,
    required this.fetcher,
    required this.labelOf,
    required this.onSelected,
    this.controller,
    this.onChanged,
    this.hintText,
    this.prefixIcon,
    this.minQueryLength = 0,
  });

  final String label;
  final Future<List<T>> Function(String query) fetcher;
  final String Function(T item) labelOf;
  final ValueChanged<T> onSelected;
  final ValueChanged<String>? onChanged;
  final TextEditingController? controller;
  final String? hintText;
  final IconData? prefixIcon;
  final int minQueryLength;

  @override
  State<SearchPickerField<T>> createState() => _SearchPickerFieldState<T>();
}

class _SearchPickerFieldState<T> extends State<SearchPickerField<T>> {
  late final TextEditingController _controller;
  final FocusNode _focusNode = FocusNode();
  Timer? _debounce;
  List<T> _results = [];
  bool _loading = false;
  int _requestId = 0;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) setState(() => _results = []);
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _focusNode.dispose();
    if (widget.controller == null) _controller.dispose();
    super.dispose();
  }

  void _onChanged(String text) {
    widget.onChanged?.call(text);
    if (text.length < widget.minQueryLength) {
      setState(() => _results = []);
      return;
    }
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () => _search(text));
  }

  Future<void> _search(String text) async {
    final requestId = ++_requestId;
    setState(() => _loading = true);
    try {
      final results = await widget.fetcher(text);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _results = results;
        _loading = false;
      });
    } catch (_) {
      if (!mounted || requestId != _requestId) return;
      setState(() => _loading = false);
    }
  }

  void _select(T item) {
    setState(() {
      _controller.text = widget.labelOf(item);
      _results = [];
    });
    _focusNode.unfocus();
    widget.onSelected(item);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _controller,
          focusNode: _focusNode,
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: widget.hintText,
            prefixIcon: widget.prefixIcon != null
                ? Icon(widget.prefixIcon)
                : null,
            suffixIcon: _loading
                ? const Padding(
                    padding: EdgeInsets.all(14),
                    child: SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                  )
                : (_controller.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _controller.clear();
                            setState(() => _results = []);
                            widget.onChanged?.call('');
                          },
                        )
                      : null),
          ),
          onChanged: _onChanged,
          onTap: () {
            if (_controller.text.isNotEmpty) _search(_controller.text);
          },
        ),
        if (_results.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(top: 4),
            constraints: const BoxConstraints(maxHeight: 220),
            decoration: BoxDecoration(
              border: Border.all(color: Theme.of(context).dividerColor),
              borderRadius: BorderRadius.circular(8),
            ),
            child: ListView.builder(
              shrinkWrap: true,
              padding: EdgeInsets.zero,
              itemCount: _results.length,
              itemBuilder: (context, index) {
                final item = _results[index];
                return ListTile(
                  dense: true,
                  title: Text(widget.labelOf(item)),
                  onTap: () => _select(item),
                );
              },
            ),
          ),
      ],
    );
  }
}
