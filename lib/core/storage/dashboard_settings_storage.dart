import 'package:shared_preferences/shared_preferences.dart';

import '../utils/date_period.dart';

/// Which kind of name [DashboardSettings.investmentFilterValue] refers to.
enum InvestmentFilterType { category, tag }

/// User-configurable dashboard preferences: which time window the hero
/// figures (spend / income / investments) use, and which category or tag
/// identifies "investments/savings" transactions for the third hero page.
class DashboardSettings {
  const DashboardSettings({
    this.period = DatePeriod.monthToDate,
    this.investmentFilterType,
    this.investmentFilterValue,
  });

  final DatePeriod period;
  final InvestmentFilterType? investmentFilterType;
  final String? investmentFilterValue;

  DashboardSettings copyWith({DatePeriod? period}) {
    return DashboardSettings(
      period: period ?? this.period,
      investmentFilterType: investmentFilterType,
      investmentFilterValue: investmentFilterValue,
    );
  }
}

class DashboardSettingsStorage {
  DashboardSettingsStorage(this._prefs);

  final SharedPreferences _prefs;

  static const _periodKey = 'dashboard_period';
  static const _investmentTypeKey = 'dashboard_investment_filter_type';
  static const _investmentValueKey = 'dashboard_investment_filter_value';

  DashboardSettings read() {
    final periodName = _prefs.getString(_periodKey);
    var period = DatePeriod.monthToDate;
    for (final p in DatePeriod.values) {
      if (p.name == periodName) period = p;
    }

    final typeName = _prefs.getString(_investmentTypeKey);
    InvestmentFilterType? type;
    for (final t in InvestmentFilterType.values) {
      if (t.name == typeName) type = t;
    }
    final value = _prefs.getString(_investmentValueKey);

    return DashboardSettings(
      period: period,
      investmentFilterType: type,
      investmentFilterValue: (value != null && value.isNotEmpty) ? value : null,
    );
  }

  Future<void> savePeriod(DatePeriod period) {
    return _prefs.setString(_periodKey, period.name);
  }

  Future<void> saveInvestmentFilter({
    InvestmentFilterType? type,
    String? value,
  }) async {
    if (type == null || value == null || value.isEmpty) {
      await _prefs.remove(_investmentTypeKey);
      await _prefs.remove(_investmentValueKey);
    } else {
      await _prefs.setString(_investmentTypeKey, type.name);
      await _prefs.setString(_investmentValueKey, value);
    }
  }
}
