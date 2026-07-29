import 'package:shared_preferences/shared_preferences.dart';

import '../utils/date_period.dart';

/// Which kind of name [DashboardSettings.savingsFilterValue] refers to, or
/// [accounts] to instead sum a balance delta across [DashboardSettings.
/// savingsAccountIds] (or every `savingAsset`-role account, when that's
/// null).
enum SavingsSourceType { category, tag, accounts }

/// User-configurable dashboard preferences: which time window the hero
/// figures (spend / income / savings) use, and how "savings" is computed
/// for the third hero page — a category/tag of matching transactions, or a
/// balance delta across chosen savings accounts.
class DashboardSettings {
  const DashboardSettings({
    this.period = DatePeriod.monthToDate,
    this.savingsSourceType = SavingsSourceType.accounts,
    this.savingsFilterValue,
    this.savingsAccountIds,
  });

  final DatePeriod period;
  final SavingsSourceType savingsSourceType;
  final String? savingsFilterValue;

  /// Account ids to include when [savingsSourceType] is [SavingsSourceType.
  /// accounts]. Null means "every `savingAsset`-role account" — the default,
  /// and it stays dynamic (picks up accounts created later) until the user
  /// deliberately narrows the selection in Settings.
  final Set<String>? savingsAccountIds;

  DashboardSettings copyWith({DatePeriod? period}) {
    return DashboardSettings(
      period: period ?? this.period,
      savingsSourceType: savingsSourceType,
      savingsFilterValue: savingsFilterValue,
      savingsAccountIds: savingsAccountIds,
    );
  }
}

class DashboardSettingsStorage {
  DashboardSettingsStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _periodKey = 'dashboard_period';
  // Keeping the on-disk key names from when this only tracked
  // investments — renaming them would silently drop existing users'
  // saved preference for no benefit.
  static const _sourceTypeKey = 'dashboard_investment_filter_type';
  static const _filterValueKey = 'dashboard_investment_filter_value';
  static const _accountIdsKey = 'dashboard_savings_account_ids';

  DashboardSettings read() {
    final periodName = _prefs.getString(_periodKey);
    var period = DatePeriod.monthToDate;
    for (final p in DatePeriod.values) {
      if (p.name == periodName) period = p;
    }

    final typeName = _prefs.getString(_sourceTypeKey);
    var type = SavingsSourceType.accounts;
    for (final t in SavingsSourceType.values) {
      if (t.name == typeName) type = t;
    }
    final value = _prefs.getString(_filterValueKey);
    final accountIds = _prefs.getStringList(_accountIdsKey);

    return DashboardSettings(
      period: period,
      savingsSourceType: type,
      savingsFilterValue: (value != null && value.isNotEmpty) ? value : null,
      savingsAccountIds: accountIds?.toSet(),
    );
  }

  Future<void> savePeriod(DatePeriod period) {
    return _prefs.setString(_periodKey, period.name);
  }

  Future<void> saveSavingsFilter({
    required SavingsSourceType type,
    String? value,
  }) async {
    await _prefs.setString(_sourceTypeKey, type.name);
    if (value == null || value.isEmpty) {
      await _prefs.remove(_filterValueKey);
    } else {
      await _prefs.setString(_filterValueKey, value);
    }
  }

  /// [accountIds] null clears the override (back to "every savings
  /// account").
  Future<void> saveSavingsAccountIds(Set<String>? accountIds) async {
    if (accountIds == null) {
      await _prefs.remove(_accountIdsKey);
    } else {
      await _prefs.setStringList(_accountIdsKey, accountIds.toList());
    }
  }
}
