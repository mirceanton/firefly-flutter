import 'package:intl/intl.dart';

/// Firefly returns amounts as decimal strings (to avoid float rounding) and
/// currency as a separate ISO code. This centralizes turning that pair into
/// display text.
class Money {
  const Money(this.amount, this.currencyCode);

  factory Money.parse(String? amount, String? currencyCode) {
    return Money(
      double.tryParse(amount ?? '') ?? 0,
      currencyCode ?? '',
    );
  }

  final double amount;
  final String currencyCode;

  String format({bool showSign = false}) {
    final formatter = NumberFormat.currency(
      name: currencyCode,
      // Firefly's currency codes are standard ISO 4217, so let intl pick the
      // symbol; fall back to the code itself if it's not recognized.
      symbol: _symbolFor(currencyCode),
    );
    final formatted = formatter.format(amount.abs());
    if (!showSign) return formatted;
    if (amount > 0) return '+$formatted';
    if (amount < 0) return '-$formatted';
    return formatted;
  }

  static String _symbolFor(String code) {
    if (code.isEmpty) return '';
    try {
      return NumberFormat.simpleCurrency(name: code).currencySymbol;
    } catch (_) {
      return code;
    }
  }
}
