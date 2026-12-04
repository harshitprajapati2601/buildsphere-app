import 'package:flutter/widgets.dart';

enum ScreenSize { phone, tablet, desktop }

ScreenSize screenSizeOf(BuildContext context) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 600) return ScreenSize.phone;
  if (width < 1024) return ScreenSize.tablet;
  return ScreenSize.desktop;
}
