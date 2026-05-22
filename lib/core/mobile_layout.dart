import 'package:flutter/material.dart';

/// Shared mobile layout constants.
abstract final class MobileLayout {
  static const double padH = 16;
  static const double padV = 12;
  static const double bottomNavClearance = 88;
  static const double fabClearance = 72;

  static EdgeInsets pagePadding({double bottom = bottomNavClearance}) =>
      EdgeInsets.fromLTRB(padH, padV, padH, bottom);

  static bool isCompact(BuildContext context) => MediaQuery.sizeOf(context).width < 400;
}
