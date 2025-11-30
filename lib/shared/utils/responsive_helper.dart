import 'package:flutter/material.dart';

class ResponsiveHelper {
  static bool isMobile(BuildContext context) {
    return MediaQuery.of(context).size.width < 600;
  }

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 600 && width < 1200;
  }

  static bool isDesktop(BuildContext context) {
    return MediaQuery.of(context).size.width >= 1200;
  }

  static Size getScreenSize(BuildContext context) {
    return MediaQuery.of(context).size;
  }

  static EdgeInsets getResponsivePadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 600) {
      return const EdgeInsets.all(24);
    } else if (width < 1200) {
      return const EdgeInsets.all(32);
    } else {
      return const EdgeInsets.all(48);
    }
  }

  static double getResponsiveFontSize(
    BuildContext context, {
    required double mobileSize,
    double? tabletSize,
    double? desktopSize,
  }) {
    if (isDesktop(context)) {
      return desktopSize ?? mobileSize * 1.2;
    } else if (isTablet(context)) {
      return tabletSize ?? mobileSize * 1.1;
    } else {
      return mobileSize;
    }
  }

  static double getResponsiveWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (isDesktop(context)) {
      return width * 0.4;
    } else if (isTablet(context)) {
      return width * 0.6;
    } else {
      return width * 0.9;
    }
  }
}
