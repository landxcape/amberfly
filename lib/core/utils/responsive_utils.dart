import 'package:material_ui/material_ui.dart';

extension ResponsiveExtension on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  bool get isMobile => screenWidth < 600;
  bool get isTablet => screenWidth >= 600 && screenWidth < 1200;
  bool get isDesktop => screenWidth >= 1200;

  double get scaleWidth => screenWidth / 375.0; // Based on designWidth
  double get scaleHeight => screenHeight / 812.0;
}

extension SizeExtension on num {
  double h(BuildContext context) => this * (MediaQuery.sizeOf(context).height / 812.0);
  double w(BuildContext context) => this * (MediaQuery.sizeOf(context).width / 375.0);
}
