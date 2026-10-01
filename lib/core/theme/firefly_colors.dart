import 'package:material_ui/material_ui.dart';

/// "Broadsheet" design-language tokens: base surfaces/ink plus colorblind-safe
/// money semantics (no red/green pairing — expense uses magenta/crimson,
/// income uses gold/amber, transfer uses the system's cyan accent). Read via
/// `Theme.of(context).extension<FireflyColors>()!` so every color flips
/// correctly between light and dark instead of being hardcoded in widgets.
@immutable
class FireflyColors extends ThemeExtension<FireflyColors> {
  const FireflyColors({
    required this.bg,
    required this.surface,
    required this.surface2,
    required this.text,
    required this.accent,
    required this.accent2,
    required this.divider,
    required this.processYellow,
    required this.expense,
    required this.expenseTint,
    required this.income,
    required this.incomeTint,
    required this.transfer,
    required this.transferTint,
  });

  final Color bg;
  final Color surface;
  final Color surface2;
  final Color text;
  final Color accent;
  final Color accent2;
  final Color divider;
  final Color processYellow;

  final Color expense;
  final Color expenseTint;
  final Color income;
  final Color incomeTint;
  final Color transfer;
  final Color transferTint;

  static const light = FireflyColors(
    bg: Color(0xFFF3F2F2),
    surface: Color(0xFFEAE9E9),
    surface2: Color(0xFFF8F4F4),
    text: Color(0xFF201E1D),
    accent: Color(0xFF0088B0),
    accent2: Color(0xFFD6006C),
    divider: Color(0x29201E1D),
    processYellow: Color(0xFFEDBB00),
    expense: Color(0xFFAA0B56),
    expenseTint: Color(0xFFFFF1F4),
    income: Color(0xFF8A6A00),
    incomeTint: Color(0xFFFDF3D6),
    transfer: Color(0xFF006786),
    transferTint: Color(0xFFE9F8FF),
  );

  static const dark = FireflyColors(
    bg: Color(0xFF17161A),
    surface: Color(0xFF211F24),
    surface2: Color(0xFF2A282E),
    text: Color(0xFFF4F2EF),
    accent: Color(0xFF62C5EE),
    accent2: Color(0xFFFF90B1),
    divider: Color(0x24F4F2EF),
    processYellow: Color(0xFFEDBB00),
    expense: Color(0xFFFF90B1),
    expenseTint: Color(0xFF3D1626),
    income: Color(0xFFF2C94D),
    incomeTint: Color(0xFF332B0C),
    transfer: Color(0xFF62C5EE),
    transferTint: Color(0xFF0F2C38),
  );

  /// Fixed 7-step qualitative palette for report category swatches, cycling
  /// through accent2/processYellow/accent/neutral ramps at two weights.
  List<Color> get categoryPalette => [
    accent2,
    processYellow,
    accent,
    text.withValues(alpha: 0.6),
    accent2.withValues(alpha: 0.55),
    accent.withValues(alpha: 0.55),
    text.withValues(alpha: 0.35),
  ];

  @override
  FireflyColors copyWith({
    Color? bg,
    Color? surface,
    Color? surface2,
    Color? text,
    Color? accent,
    Color? accent2,
    Color? divider,
    Color? processYellow,
    Color? expense,
    Color? expenseTint,
    Color? income,
    Color? incomeTint,
    Color? transfer,
    Color? transferTint,
  }) {
    return FireflyColors(
      bg: bg ?? this.bg,
      surface: surface ?? this.surface,
      surface2: surface2 ?? this.surface2,
      text: text ?? this.text,
      accent: accent ?? this.accent,
      accent2: accent2 ?? this.accent2,
      divider: divider ?? this.divider,
      processYellow: processYellow ?? this.processYellow,
      expense: expense ?? this.expense,
      expenseTint: expenseTint ?? this.expenseTint,
      income: income ?? this.income,
      incomeTint: incomeTint ?? this.incomeTint,
      transfer: transfer ?? this.transfer,
      transferTint: transferTint ?? this.transferTint,
    );
  }

  @override
  FireflyColors lerp(ThemeExtension<FireflyColors>? other, double t) {
    if (other is! FireflyColors) return this;
    return FireflyColors(
      bg: Color.lerp(bg, other.bg, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surface2: Color.lerp(surface2, other.surface2, t)!,
      text: Color.lerp(text, other.text, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accent2: Color.lerp(accent2, other.accent2, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      processYellow: Color.lerp(processYellow, other.processYellow, t)!,
      expense: Color.lerp(expense, other.expense, t)!,
      expenseTint: Color.lerp(expenseTint, other.expenseTint, t)!,
      income: Color.lerp(income, other.income, t)!,
      incomeTint: Color.lerp(incomeTint, other.incomeTint, t)!,
      transfer: Color.lerp(transfer, other.transfer, t)!,
      transferTint: Color.lerp(transferTint, other.transferTint, t)!,
    );
  }
}

extension FireflyColorsContext on BuildContext {
  FireflyColors get colors => Theme.of(this).extension<FireflyColors>()!;

  /// Semantic color for a signed money amount — positive reads as income,
  /// negative as expense, zero falls back to plain ink.
  Color amountColor(double amount) {
    if (amount > 0) return colors.income;
    if (amount < 0) return colors.expense;
    return colors.text;
  }
}
