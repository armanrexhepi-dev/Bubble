import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Color(0xFF5B4AE8);
  static const Color primaryDark = Color(0xFF3D32B8);
  static const Color accent = Color(0xFF00C9B7);
  static const Color coral = Color(0xFFFF6B6B);
  static const Color notify = Color(0xFFFF9500);
  static const Color chatPink = Color(0xFFFF6BCB);
  static const Color chatBlue = Color(0xFF4DA6FF);
  static const Color chatGreen = Color(0xFF34D399);
  static const Color surface = Color(0xFFF5F6FA);
  static const Color card = Colors.white;
  static const Color textPrimary = Color(0xFF1A1D26);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color safe = Color(0xFF22C55E);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);

  static const LinearGradient brandGradient = LinearGradient(
    colors: [Color(0xFF5B4AE8), Color(0xFF00C9B7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const List<Color> chatColors = [
    chatPink,
    chatBlue,
    chatGreen,
    primary,
    coral,
    accent
  ];

  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final bg = isDark ? const Color(0xFF12141C) : surface;
    final cardColor = isDark ? const Color(0xFF1E2230) : card;
    final text = isDark ? const Color(0xFFF3F4F6) : textPrimary;
    final sub = isDark ? const Color(0xFF9CA3AF) : textSecondary;

    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      visualDensity: VisualDensity.compact,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        brightness: brightness,
        primary: primary,
        secondary: accent,
        surface: bg,
      ),
      scaffoldBackgroundColor: bg,
      fontFamily: 'Roboto',
    );

    return base.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle:
            TextStyle(color: text, fontSize: 17, fontWeight: FontWeight.w700),
        foregroundColor: text,
        toolbarHeight: 56,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
              color:
                  isDark ? const Color(0xFF374151) : const Color(0xFFE5E7EB)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 2),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 64,
        backgroundColor: cardColor,
        indicatorColor: primary.withValues(alpha: 0.15),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 10,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
            color: selected ? primary : sub,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(size: 22, color: selected ? primary : sub);
        }),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 4,
        sizeConstraints: BoxConstraints(minWidth: 56, minHeight: 56),
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
        minLeadingWidth: 28,
        textColor: text,
        iconColor: sub,
        subtitleTextStyle: TextStyle(fontSize: 13, color: sub, height: 1.35),
      ),
      textTheme:
          base.textTheme.apply(bodyColor: text, displayColor: text).copyWith(
                headlineMedium: TextStyle(
                    fontSize: 26, fontWeight: FontWeight.bold, color: text),
                titleLarge: TextStyle(
                    fontSize: 18, fontWeight: FontWeight.w600, color: text),
                bodyMedium: TextStyle(fontSize: 14, color: sub, height: 1.4),
                bodySmall: TextStyle(fontSize: 12, color: sub),
              ),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
