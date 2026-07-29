/// One budget's spend against its limit for a given period — the Budgets
/// tab's list row. [limit] is null when the budget has no budget-limit set
/// for this period (Firefly lets a budget exist without ever capping it).
class BudgetProgress {
  const BudgetProgress({
    required this.id,
    required this.name,
    required this.spent,
    required this.limit,
    required this.currencyCode,
  });

  final String id;
  final String name;
  final double spent;
  final double? limit;
  final String currencyCode;

  bool get hasLimit => limit != null && limit! > 0;

  /// 0–1, clamped — how much of the limit has been spent. 0 when there's no
  /// limit to measure against.
  double get fraction => hasLimit ? (spent / limit!).clamp(0, 1) : 0;

  bool get isOverLimit => hasLimit && spent > limit!;
}
