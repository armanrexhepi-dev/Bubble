import 'package:flutter/material.dart';

/// Keeps Bubble at phone width on web/desktop; full width on real narrow screens.
class MobileAppFrame extends StatelessWidget {
  const MobileAppFrame({super.key, required this.child});

  static const double phoneWidth = 390;
  static const double phoneHeight = 844;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isPhoneSized = size.width <= phoneWidth + 24;

    Widget content = child;

    if (!isPhoneSized) {
      content = Center(
        child: Container(
          width: phoneWidth,
          height: size.height.clamp(phoneHeight, 920),
          margin: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 48,
                offset: const Offset(0, 16),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: content,
        ),
      );
    }

    return ColoredBox(
      color: const Color(0xFF0F1117),
      child: content,
    );
  }
}
