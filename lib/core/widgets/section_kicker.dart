import 'package:material_ui/material_ui.dart';

/// Small uppercase section header ("ACCOUNTS", "TRANSACTIONS"), optionally
/// paired with a trailing action (a link, a button) on the same row.
class SectionKicker extends StatelessWidget {
  const SectionKicker(this.label, {super.key, this.trailing, this.subtitle});

  final String label;
  final Widget? trailing;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final kickerStyle = Theme.of(context).textTheme.labelLarge;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label.toUpperCase(), style: kickerStyle),
              if (subtitle != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    subtitle!,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
            ],
          ),
        ),
        ?trailing,
      ],
    );
  }
}
