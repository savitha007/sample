import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';

enum ScreenSize { mobile, tablet, desktop }

abstract final class Responsive {
  static ScreenSize sizeOf(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= AppConstants.desktopBreakpoint) {
      return ScreenSize.desktop;
    }
    if (width >= AppConstants.mobileBreakpoint) {
      return ScreenSize.tablet;
    }
    return ScreenSize.mobile;
  }

  static bool isMobile(BuildContext context) => sizeOf(context) == ScreenSize.mobile;

  static bool isTablet(BuildContext context) => sizeOf(context) == ScreenSize.tablet;

  static bool isDesktop(BuildContext context) => sizeOf(context) == ScreenSize.desktop;

  static int gridColumns(BuildContext context, {int mobile = 1, int tablet = 2, int desktop = 3}) {
    return switch (sizeOf(context)) {
      ScreenSize.mobile => mobile,
      ScreenSize.tablet => tablet,
      ScreenSize.desktop => desktop,
    };
  }

  static EdgeInsets pagePadding(BuildContext context) {
    return switch (sizeOf(context)) {
      ScreenSize.mobile => const EdgeInsets.all(AppConstants.spaceMd),
      ScreenSize.tablet => const EdgeInsets.symmetric(
          horizontal: AppConstants.spaceLg,
          vertical: AppConstants.spaceMd,
        ),
      ScreenSize.desktop => const EdgeInsets.all(AppConstants.spaceLg),
    };
  }
}
