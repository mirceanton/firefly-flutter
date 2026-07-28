/// Filter criteria for the transaction list, translated into Firefly's
/// search query language (https://docs.firefly-iii.org/how-to/firefly-iii/features/search/)
/// when any criterion is set, or a plain paginated list call when empty.
///
/// Account/category/tag are matched by name (not id) because that's what
/// Firefly's search triggers accept.
class TransactionFilter {
  const TransactionFilter({
    this.start,
    this.end,
    this.accountName,
    this.categoryName,
    this.tagName,
    this.searchText,
  });

  final DateTime? start;
  final DateTime? end;
  final String? accountName;
  final String? categoryName;
  final String? tagName;
  final String? searchText;

  bool get isEmpty =>
      start == null &&
      end == null &&
      accountName == null &&
      categoryName == null &&
      tagName == null &&
      (searchText == null || searchText!.trim().isEmpty);

  /// Whether any filter dimension other than the free-text search is set —
  /// drives the filter icon's badge, since search has its own always-visible
  /// field.
  bool get hasStructuredFilters =>
      start != null ||
      end != null ||
      accountName != null ||
      categoryName != null ||
      tagName != null;

  TransactionFilter copyWith({
    DateTime? Function()? start,
    DateTime? Function()? end,
    String? Function()? accountName,
    String? Function()? categoryName,
    String? Function()? tagName,
    String? Function()? searchText,
  }) {
    return TransactionFilter(
      start: start != null ? start() : this.start,
      end: end != null ? end() : this.end,
      accountName: accountName != null ? accountName() : this.accountName,
      categoryName: categoryName != null ? categoryName() : this.categoryName,
      tagName: tagName != null ? tagName() : this.tagName,
      searchText: searchText != null ? searchText() : this.searchText,
    );
  }

  static const empty = TransactionFilter();

  String? toSearchQuery() {
    if (isEmpty) return null;
    final parts = <String>[];
    if (start != null) parts.add('date_after:${_fmtDate(start!)}');
    if (end != null) parts.add('date_before:${_fmtDate(end!)}');
    if (accountName != null) parts.add('account_is:"$accountName"');
    if (categoryName != null) parts.add('category_is:"$categoryName"');
    if (tagName != null) parts.add('tag_is:"$tagName"');
    final text = searchText?.trim();
    if (text != null && text.isNotEmpty) {
      parts.add('description_contains:"$text"');
    }
    return parts.join(' ');
  }

  static String _fmtDate(DateTime d) {
    final mm = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return '${d.year}-$mm-$dd';
  }
}
