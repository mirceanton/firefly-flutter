import 'package:flutter/material.dart';

import '../../../core/theme/design_tokens.dart';
import '../../../core/widgets/app_segmented_control.dart';
import '../../../core/widgets/section_kicker.dart';
import '../../categories/presentation/categories_screen.dart';
import '../../categories/presentation/category_form_sheet.dart';
import '../../tags/presentation/tag_form_sheet.dart';
import '../../tags/presentation/tags_screen.dart';

enum _OrganizeTab { categories, tags }

/// Hosts the Categories and Tags management pages behind a segmented
/// control (Broadsheet doesn't use underlined tab bars) so each stays a
/// full, dedicated page (own list, own CRUD) without needing two separate
/// slots in the bottom nav / rail.
class OrganizeScreen extends StatefulWidget {
  const OrganizeScreen({super.key});

  @override
  State<OrganizeScreen> createState() => _OrganizeScreenState();
}

class _OrganizeScreenState extends State<OrganizeScreen> {
  _OrganizeTab _tab = _OrganizeTab.categories;

  @override
  Widget build(BuildContext context) {
    final isCategories = _tab == _OrganizeTab.categories;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                0,
              ),
              child: SectionKicker(
                'Organize',
                trailing: OutlinedButton.icon(
                  onPressed: () => isCategories
                      ? showCategoryFormSheet(context)
                      : showTagFormSheet(context),
                  icon: const Icon(Icons.add, size: 16),
                  label: Text(isCategories ? 'Add category' : 'Add tag'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(0, 36),
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.sm,
              ),
              child: AppSegmentedControl<_OrganizeTab>(
                selected: _tab,
                segments: const [
                  AppSegment(
                    value: _OrganizeTab.categories,
                    label: 'Categories',
                    icon: Icons.folder_outlined,
                  ),
                  AppSegment(
                    value: _OrganizeTab.tags,
                    label: 'Tags',
                    icon: Icons.label_outline,
                  ),
                ],
                onChanged: (tab) => setState(() => _tab = tab),
              ),
            ),
            Expanded(
              child: isCategories
                  ? const CategoriesScreen()
                  : const TagsScreen(),
            ),
          ],
        ),
      ),
    );
  }
}
