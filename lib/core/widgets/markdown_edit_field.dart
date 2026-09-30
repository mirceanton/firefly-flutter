import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/design_tokens.dart';
import '../theme/firefly_colors.dart';

enum _EditMode { write, preview }

/// A text field for a markdown-bearing description, with a Write/Preview
/// toggle — Broadsheet's [AppTextField] caption-above-input look, but
/// swappable for a rendered [MarkdownBody] of the same text.
class MarkdownEditField extends StatefulWidget {
  const MarkdownEditField({
    super.key,
    required this.controller,
    this.label = 'Description',
  });

  final TextEditingController controller;
  final String label;

  @override
  State<MarkdownEditField> createState() => _MarkdownEditFieldState();
}

class _MarkdownEditFieldState extends State<MarkdownEditField> {
  _EditMode _mode = _EditMode.write;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                widget.label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: colors.text.withValues(alpha: 0.6),
                ),
              ),
            ),
            _ModeChip(
              label: 'Write',
              active: _mode == _EditMode.write,
              onTap: () => setState(() => _mode = _EditMode.write),
            ),
            const SizedBox(width: AppSpacing.sm),
            _ModeChip(
              label: 'Preview',
              active: _mode == _EditMode.preview,
              onTap: () => setState(() => _mode = _EditMode.preview),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        if (_mode == _EditMode.write)
          TextFormField(
            controller: widget.controller,
            minLines: 4,
            maxLines: 10,
            decoration: const InputDecoration(
              hintText: 'Supports markdown — **bold**, _italic_, lists...',
            ),
          )
        else
          AnimatedBuilder(
            animation: widget.controller,
            builder: (context, _) {
              final text = widget.controller.text.trim();
              return Container(
                width: double.infinity,
                constraints: const BoxConstraints(minHeight: 96),
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  border: Border.all(color: colors.divider),
                  borderRadius: AppRadius.mediumBorder,
                ),
                child: text.isEmpty
                    ? Text(
                        'Nothing to preview',
                        style: TextStyle(
                          color: colors.text.withValues(alpha: 0.4),
                        ),
                      )
                    // flutter_markdown_plus still resolves its styles through the
                    // legacy package:flutter/material.dart Theme, which a
                    // material_ui MaterialApp doesn't provide — without this
                    // bridge the preview falls back to the default light
                    // typography (near-black Roboto on our dark background).
                    // Drop once flutter_markdown_plus migrates to material_ui.
                    // ignore: deprecated_member_use
                    : MaterialUiCompatibilityBridge(
                        child: MarkdownBody(data: text),
                      ),
              );
            },
          ),
      ],
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.smallBorder,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? colors.accent : colors.text.withValues(alpha: 0.4),
          ),
        ),
      ),
    );
  }
}
