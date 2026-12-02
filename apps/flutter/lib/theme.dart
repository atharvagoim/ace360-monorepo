import 'package:flutter/material.dart';

class C {
  static const bg = Color(0xFFFAF8F5);
  static const surface = Color(0xFFF4F2EE);
  static const surface2 = Color(0xFFE9E6E0);
  static const border = Color(0xFFE6E2DB);
  static const ink = Color(0xFF1A1816);
  static const muted = Color(0xFF7C776F);
  static const rust = Color(0xFF9C4710);
  static const rustSoft = Color(0xFFFBE7D8);
  static const green = Color(0xFF5E7F63);
  static const greenChip = Color(0xFFD3EBD6);
  static const greenInk = Color(0xFF1F6B35);
}

FontWeight _fw(double w) => FontWeight.values[((w / 100).round() - 1).clamp(0, 8)];

TextStyle serif(double size, {double w = 600, Color color = C.ink, double? h, double? ls, TextDecoration? deco}) =>
    TextStyle(
      fontFamily: 'Playfair',
      fontSize: size,
      color: color,
      height: h,
      letterSpacing: ls,
      decoration: deco,
      fontWeight: _fw(w),
      fontVariations: [FontVariation('wght', w)],
    );

TextStyle sans(double size, {double w = 400, Color color = C.ink, double? h, double? ls, TextDecoration? deco, String? family}) =>
    TextStyle(
      fontFamily: family ?? 'Inter',
      fontSize: size,
      color: color,
      height: h,
      letterSpacing: ls,
      decoration: deco,
      fontWeight: _fw(w),
      fontVariations: [FontVariation('wght', w)],
    );

/// Indian digit grouping: 120498 -> ₹1,20,498
String inr(int v) {
  final neg = v < 0;
  var s = v.abs().toString();
  if (s.length > 3) {
    final last3 = s.substring(s.length - 3);
    var rest = s.substring(0, s.length - 3);
    final parts = <String>[];
    while (rest.length > 2) {
      parts.insert(0, rest.substring(rest.length - 2));
      rest = rest.substring(0, rest.length - 2);
    }
    if (rest.isNotEmpty) parts.insert(0, rest);
    s = '${parts.join(',')},$last3';
  }
  return '${neg ? '-' : ''}₹$s';
}

BoxDecoration cardBox({double radius = 22, Color color = C.surface, Color border = C.border, bool shadow = true}) =>
    BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(color: border),
      boxShadow: shadow
          ? [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 14, offset: const Offset(0, 4))]
          : null,
    );

ThemeData buildTheme() => ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: C.bg,
      colorScheme: ColorScheme.fromSeed(seedColor: C.rust, surface: C.bg),
      fontFamily: 'Inter',
      splashFactory: InkRipple.splashFactory,
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: C.ink,
        contentTextStyle: sans(14, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
