import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../theme/design_tokens.dart';
import '../theme/firefly_colors.dart';
import 'nav_add_sheet.dart';

/// Wraps the primary tab destinations (dashboard / transactions / organize /
/// reports) in a bottom nav bar with a raised center "Add" action on narrow
/// (phone) layouts, or a side nav rail on wide (tablet / desktop / web)
/// layouts, backed by go_router's [StatefulNavigationShell] so each tab
/// keeps its own navigation stack. "Add" isn't a routed destination — it
/// opens a modal sheet of creation shortcuts (see [showNavAddSheet]).
class AdaptiveScaffold extends StatelessWidget {
  const AdaptiveScaffold({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _destinations = [
    _Destination(icon: Icons.home_outlined, label: 'Dashboard'),
    _Destination(icon: Icons.receipt_long_outlined, label: 'Transactions'),
    _Destination(icon: Icons.folder_outlined, label: 'Organize'),
    _Destination(icon: Icons.pie_chart_outline, label: 'Reports'),
  ];

  void _onDestinationSelected(int index) {
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.sizeOf(context).width >= 840;
    final colors = context.colors;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            Container(
              width: 96,
              color: colors.bg,
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.xl),
                  Text(
                    'FF',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontSize: 22,
                      color: colors.accent,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  _AddButton(size: 44, onTap: () => showNavAddSheet(context)),
                  const SizedBox(height: AppSpacing.xl),
                  for (var i = 0; i < _destinations.length; i++)
                    _RailItem(
                      destination: _destinations[i],
                      selected: navigationShell.currentIndex == i,
                      onTap: () => _onDestinationSelected(i),
                    ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Settings',
                    onPressed: () => context.push('/settings'),
                    icon: Icon(
                      Icons.settings_outlined,
                      color: colors.text.withValues(alpha: 0.6),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                ],
              ),
            ),
            VerticalDivider(width: 1, color: colors.divider),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: SizedBox(
        height: 76,
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            Container(
              height: 64,
              alignment: Alignment.bottomCenter,
              decoration: BoxDecoration(
                color: colors.bg,
                border: Border(top: BorderSide(color: colors.divider)),
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: [
                    Expanded(
                      child: _NavItem(
                        destination: _destinations[0],
                        selected: navigationShell.currentIndex == 0,
                        onTap: () => _onDestinationSelected(0),
                      ),
                    ),
                    Expanded(
                      child: _NavItem(
                        destination: _destinations[1],
                        selected: navigationShell.currentIndex == 1,
                        onTap: () => _onDestinationSelected(1),
                      ),
                    ),
                    const Expanded(child: SizedBox()),
                    Expanded(
                      child: _NavItem(
                        destination: _destinations[2],
                        selected: navigationShell.currentIndex == 2,
                        onTap: () => _onDestinationSelected(2),
                      ),
                    ),
                    Expanded(
                      child: _NavItem(
                        destination: _destinations[3],
                        selected: navigationShell.currentIndex == 3,
                        onTap: () => _onDestinationSelected(3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              child: _AddButton(
                size: 50,
                onTap: () => showNavAddSheet(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  const _AddButton({required this.size, required this.onTap});

  final double size;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final onAccent = Theme.of(context).colorScheme.onPrimary;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: colors.accent,
        borderRadius: AppRadius.largeBorder,
        boxShadow: AppShadows.md(Theme.of(context).brightness),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: AppRadius.largeBorder,
          onTap: onTap,
          child: Icon(Icons.add, color: onAccent, size: size * 0.46),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final _Destination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = selected
        ? colors.accent
        : colors.text.withValues(alpha: 0.55);
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 2,
            width: 22,
            color: selected ? colors.accent : Colors.transparent,
          ),
          const SizedBox(height: 6),
          Icon(destination.icon, color: color, size: 22),
          const SizedBox(height: 2),
          Text(
            destination.label,
            style: TextStyle(
              fontSize: 10,
              color: color,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}

class _RailItem extends StatelessWidget {
  const _RailItem({
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final _Destination destination;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final color = selected
        ? colors.accent
        : colors.text.withValues(alpha: 0.55);
    return InkWell(
      onTap: onTap,
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          border: Border(
            left: BorderSide(
              color: selected ? colors.accent : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(destination.icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(
              destination.label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Destination {
  const _Destination({required this.icon, required this.label});

  final IconData icon;
  final String label;
}
