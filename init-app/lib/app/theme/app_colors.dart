import 'package:flutter/material.dart';

class BrandColors extends ThemeExtension<BrandColors> {
  const BrandColors({required this.ink, required this.accent});
  final Color ink, accent;
  @override
  BrandColors copyWith({Color? ink, Color? accent}) =>
      BrandColors(ink: ink ?? this.ink, accent: accent ?? this.accent);
  @override
  BrandColors lerp(ThemeExtension<BrandColors>? other, double t) =>
      other is BrandColors
      ? BrandColors(
          ink: Color.lerp(ink, other.ink, t)!,
          accent: Color.lerp(accent, other.accent, t)!,
        )
      : this;
}

class AppColors {
  AppColors._();
  static Color ink(BuildContext context) =>
      Theme.of(context).extension<BrandColors>()?.ink ?? primaryDark;
  static Color highlight(BuildContext context) =>
      Theme.of(context).extension<BrandColors>()?.accent ?? accent;

  // Paper, graphite ink and copper. Green is reserved for positive outcomes.
  static const Color primary = Color(0xFF965238);
  static const Color primaryLight = Color(0xFFEBB08A);
  static const Color primaryDark = Color(0xFF272D34);
  static const Color primaryContainer = Color(0xFFF1DFD2);

  static const Color secondary = Color(0xFF526B79);
  static const Color secondaryLight = Color(0xFFB0C7D1);
  static const Color secondaryDark = Color(0xFF314752);
  static const Color secondaryContainer = Color(0xFFDFE7EB);

  static const Color accent = Color(0xFFE58B60);
  static const Color accentContainer = Color(0xFFF7E1D3);

  static const Color background = Color(0xFFF3EFE7);
  static const Color surface = Color(0xFFFFFCF7);
  static const Color surfaceVariant = Color(0xFFECE5DB);

  static const Color onBackground = Color(0xFF292F35);
  static const Color onSurface = Color(0xFF292F35);
  static const Color onSurfaceVariant = Color(0xFF666A70);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onSecondary = Color(0xFFFFFFFF);

  static const Color success = Color(0xFF4E7654);
  static const Color warning = Color(0xFFA9732F);
  static const Color error = Color(0xFFB5483B);
  static const Color errorDark = Color(0xFFFFB4AB);
  static const Color info = Color(0xFF4A6970);

  static const Color backgroundDark = Color(0xFF1C2026);
  static const Color surfaceDark = Color(0xFF272D34);
  static const Color surfaceVariantDark = Color(0xFF343B44);
  static const Color onBackgroundDark = Color(0xFFF4F0E7);
  static const Color onSurfaceDark = Color(0xFFF4F0E7);
  static const Color onSurfaceVariantDark = Color(0xFFB9C0C8);
}
