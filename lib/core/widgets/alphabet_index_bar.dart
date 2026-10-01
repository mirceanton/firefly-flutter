import 'package:material_ui/material_ui.dart';

import '../theme/firefly_colors.dart';

/// A-Z (+ "#" for non-alphabetic labels) quick-scroll strip. Tap or drag
/// anywhere along it to jump to a section; letters with no matching items
/// are dimmed and, if touched, resolve to the nearest letter that *does*
/// have items rather than doing nothing.
class AlphabetIndexBar extends StatefulWidget {
  const AlphabetIndexBar({
    super.key,
    required this.availableLetters,
    required this.onLetterSelected,
  });

  final Set<String> availableLetters;
  final ValueChanged<String> onLetterSelected;

  static const letters = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z',
    '#',
  ];

  @override
  State<AlphabetIndexBar> createState() => _AlphabetIndexBarState();
}

class _AlphabetIndexBarState extends State<AlphabetIndexBar> {
  String? _active;

  String? _resolve(String letter) {
    if (widget.availableLetters.isEmpty) return null;
    if (widget.availableLetters.contains(letter)) return letter;
    final letters = AlphabetIndexBar.letters;
    final index = letters.indexOf(letter);
    for (var radius = 1; radius < letters.length; radius++) {
      final before = index - radius;
      if (before >= 0 && widget.availableLetters.contains(letters[before])) {
        return letters[before];
      }
      final after = index + radius;
      if (after < letters.length &&
          widget.availableLetters.contains(letters[after])) {
        return letters[after];
      }
    }
    return null;
  }

  void _handleTouch(Offset localPosition, double height) {
    final letters = AlphabetIndexBar.letters;
    final slot = height / letters.length;
    final index = (localPosition.dy / slot).floor().clamp(
      0,
      letters.length - 1,
    );
    final resolved = _resolve(letters[index]);
    if (resolved == null) return;
    if (resolved != _active) {
      setState(() => _active = resolved);
      widget.onLetterSelected(resolved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return LayoutBuilder(
      builder: (context, constraints) {
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) =>
              _handleTouch(d.localPosition, constraints.maxHeight),
          onTapUp: (_) => setState(() => _active = null),
          onVerticalDragStart: (d) =>
              _handleTouch(d.localPosition, constraints.maxHeight),
          onVerticalDragUpdate: (d) =>
              _handleTouch(d.localPosition, constraints.maxHeight),
          onVerticalDragEnd: (_) => setState(() => _active = null),
          onVerticalDragCancel: () => setState(() => _active = null),
          child: SizedBox(
            width: 20,
            height: constraints.maxHeight,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final letter in AlphabetIndexBar.letters)
                  Text(
                    letter,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: letter == _active
                          ? FontWeight.w800
                          : FontWeight.w600,
                      color: widget.availableLetters.contains(letter)
                          ? (letter == _active
                                ? colors.accent
                                : colors.text.withValues(alpha: 0.6))
                          : colors.text.withValues(alpha: 0.2),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
