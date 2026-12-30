import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../routes/app_destinations.dart';
import '../utils/responsive.dart';

class ResponsiveScaffold extends StatelessWidget {
  const ResponsiveScaffold({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
    required this.body,
  });

  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final Widget body;

  @override
  Widget build(BuildContext context) {
    final screenSize = Responsive.sizeOf(context);
    final isMobile = screenSize == ScreenSize.mobile;
    final isDesktop = screenSize == ScreenSize.desktop;

    if (isMobile) {
      return Scaffold(
        appBar: AppBar(
          title: const _BrandTitle(),
        ),
        body: body,
        bottomNavigationBar: NavigationBar(
          selectedIndex: selectedIndex,
          onDestinationSelected: onDestinationSelected,
          destinations: [
            for (final item in AppDestinations.items)
              NavigationDestination(
                icon: Icon(item.icon),
                selectedIcon: Icon(item.selectedIcon),
                label: item.label,
              ),
          ],
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: isDesktop,
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            labelType: isDesktop ? NavigationRailLabelType.none : NavigationRailLabelType.all,
            leading: Padding(
              padding: const EdgeInsets.symmetric(
                vertical: AppConstants.spaceMd,
                horizontal: AppConstants.spaceSm,
              ),
              child: isDesktop
                  ? const _BrandTitle()
                  : Icon(
                      Icons.favorite_rounded,
                      color: Theme.of(context).colorScheme.primary,
                      size: 28,
                    ),
            ),
            destinations: [
              for (final item in AppDestinations.items)
                NavigationRailDestination(
                  icon: Icon(item.icon),
                  selectedIcon: Icon(item.selectedIcon),
                  label: Text(item.label),
                ),
            ],
          ),
          const VerticalDivider(width: 1, thickness: 1),
          Expanded(
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: AppConstants.maxContentWidth),
                child: body,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BrandTitle extends StatelessWidget {
  const _BrandTitle();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.favorite_rounded, color: theme.colorScheme.primary),
        const SizedBox(width: AppConstants.spaceSm),
        Text(
          AppConstants.appName,
          style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }
}
