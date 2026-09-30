import 'package:material_ui/material_ui.dart';

import '../theme/design_tokens.dart';
import '../theme/firefly_colors.dart';
import 'alphabet_index_bar.dart';

/// Search bar + alphabetically-grouped, sectioned list with a right-hand
/// [AlphabetIndexBar] for fast scrubbing — for lists (Categories, Tags) that
/// can grow long enough that plain scrolling gets tedious. Section headers
/// and the index bar drop out while a search query is active, since a
/// filtered result set doesn't benefit from either.
class SearchableAlphabetList<T> extends StatefulWidget {
  const SearchableAlphabetList({
    super.key,
    required this.items,
    required this.labelOf,
    required this.tileBuilder,
    required this.searchHint,
    required this.emptyLabel,
    this.noResultsLabel = 'No matches.',
  });

  final List<T> items;
  final String Function(T item) labelOf;
  final Widget Function(BuildContext context, T item) tileBuilder;
  final String searchHint;
  final String emptyLabel;
  final String noResultsLabel;

  @override
  State<SearchableAlphabetList<T>> createState() =>
      _SearchableAlphabetListState<T>();
}

class _SearchableAlphabetListState<T> extends State<SearchableAlphabetList<T>> {
  final _searchController = TextEditingController();
  final Map<String, GlobalKey> _sectionKeys = {
    for (final letter in AlphabetIndexBar.letters) letter: GlobalKey(),
  };
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _letterFor(String label) {
    if (label.isEmpty) return '#';
    final ch = label[0].toUpperCase();
    return RegExp(r'^[A-Z]$').hasMatch(ch) ? ch : '#';
  }

  void _jumpTo(String letter) {
    final sectionContext = _sectionKeys[letter]?.currentContext;
    if (sectionContext == null) return;
    Scrollable.ensureVisible(
      sectionContext,
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    if (widget.items.isEmpty) {
      return ListView(
        children: [
          const SizedBox(height: 120),
          Center(child: Text(widget.emptyLabel)),
        ],
      );
    }

    final query = _query.trim().toLowerCase();
    final filtered = query.isEmpty
        ? widget.items
        : widget.items
              .where(
                (item) => widget.labelOf(item).toLowerCase().contains(query),
              )
              .toList();
    final sorted = [...filtered]
      ..sort(
        (a, b) => widget
            .labelOf(a)
            .toLowerCase()
            .compareTo(widget.labelOf(b).toLowerCase()),
      );

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.sm,
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: widget.searchHint,
              prefixIcon: Icon(
                Icons.search,
                color: colors.text.withValues(alpha: 0.6),
              ),
            ),
          ),
        ),
        Expanded(
          child: sorted.isEmpty
              ? ListView(
                  children: [
                    const SizedBox(height: 120),
                    Center(child: Text(widget.noResultsLabel)),
                  ],
                )
              : query.isNotEmpty
              ? ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    0,
                    AppSpacing.lg,
                    AppSpacing.xxl,
                  ),
                  children: [
                    for (final item in sorted)
                      widget.tileBuilder(context, item),
                  ],
                )
              : _GroupedList(
                  sorted: sorted,
                  labelOf: widget.labelOf,
                  letterFor: _letterFor,
                  tileBuilder: widget.tileBuilder,
                  sectionKeys: _sectionKeys,
                  onLetterSelected: _jumpTo,
                ),
        ),
      ],
    );
  }
}

class _GroupedList<T> extends StatelessWidget {
  const _GroupedList({
    required this.sorted,
    required this.labelOf,
    required this.letterFor,
    required this.tileBuilder,
    required this.sectionKeys,
    required this.onLetterSelected,
  });

  final List<T> sorted;
  final String Function(T item) labelOf;
  final String Function(String label) letterFor;
  final Widget Function(BuildContext context, T item) tileBuilder;
  final Map<String, GlobalKey> sectionKeys;
  final ValueChanged<String> onLetterSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final groups = <String, List<T>>{};
    for (final item in sorted) {
      groups.putIfAbsent(letterFor(labelOf(item)), () => []).add(item);
    }
    final sortedLetters = groups.keys.toList()
      ..sort((a, b) {
        if (a == '#') return 1;
        if (b == '#') return -1;
        return a.compareTo(b);
      });

    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          // A lazy ListView only mounts elements near the viewport, so
          // GlobalKeys on far-off sections have no currentContext yet and
          // Scrollable.ensureVisible silently no-ops. Category/tag lists are
          // small enough that building eagerly (like DateGroupedTransactionList
          // does) is cheap and keeps every section's key resolvable.
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              0,
              AppSpacing.sm,
              AppSpacing.xxl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final letter in sortedLetters) ...[
                  Padding(
                    key: sectionKeys[letter],
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.xs,
                      AppSpacing.md,
                      0,
                      AppSpacing.xs,
                    ),
                    child: Text(
                      letter,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: colors.text.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                  for (final item in groups[letter]!)
                    tileBuilder(context, item),
                ],
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(
            right: AppSpacing.xs,
            top: AppSpacing.sm,
            bottom: AppSpacing.sm,
          ),
          child: AlphabetIndexBar(
            availableLetters: groups.keys.toSet(),
            onLetterSelected: onLetterSelected,
          ),
        ),
      ],
    );
  }
}
