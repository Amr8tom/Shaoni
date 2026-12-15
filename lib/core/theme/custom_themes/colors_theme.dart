import 'package:flutter/material.dart';

import '../../constants/colors.dart';

/// Colors that change between the light and the dark (black) theme.
/// Read them with `context.colors` (see theme_extension.dart).
@immutable
class DColorsTheme extends ThemeExtension<DColorsTheme> {
  const DColorsTheme({
    required this.background,
    required this.surface,
    required this.card,
    required this.border,
    required this.textPrimary,
    required this.textSecondary,
    required this.textHint,
    required this.mint,
    required this.primary,
    required this.logoutTile,
  });

  /// Screen background
  final Color background;

  /// Raised elements (nav bar, avatar circle, small buttons)
  final Color surface;

  /// Cards, chips and fields
  final Color card;
  final Color border;
  final Color textPrimary;
  final Color textSecondary;
  final Color textHint;

  /// Icon tiles / selected chip background
  final Color mint;
  final Color primary;
  final Color logoutTile;

  static final light = DColorsTheme(
    background: ColorRes.white,
    surface: ColorRes.white,
    card: ColorRes.surfaceLight,
    border: ColorRes.borderLight,
    textPrimary: ColorRes.textNavy,
    textSecondary: ColorRes.textNavy.withValues(alpha: 0.6),
    textHint: ColorRes.textHint,
    mint: ColorRes.mintLight,
    primary: ColorRes.primary,
    logoutTile: ColorRes.logoutRedLight,
  );

  static const dark = DColorsTheme(
    background: ColorRes.darkBackground,
    surface: ColorRes.darkSurface,
    card: ColorRes.darkCard,
    border: ColorRes.darkBorder,
    textPrimary: ColorRes.darkTextPrimary,
    textSecondary: ColorRes.darkTextSecondary,
    textHint: ColorRes.darkTextHint,
    mint: ColorRes.darkMint,
    primary: ColorRes.darkPrimary,
    logoutTile: ColorRes.darkLogoutRed,
  );

  @override
  DColorsTheme copyWith({
    Color? background,
    Color? surface,
    Color? card,
    Color? border,
    Color? textPrimary,
    Color? textSecondary,
    Color? textHint,
    Color? mint,
    Color? primary,
    Color? logoutTile,
  }) {
    return DColorsTheme(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      card: card ?? this.card,
      border: border ?? this.border,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textHint: textHint ?? this.textHint,
      mint: mint ?? this.mint,
      primary: primary ?? this.primary,
      logoutTile: logoutTile ?? this.logoutTile,
    );
  }

  @override
  DColorsTheme lerp(DColorsTheme? other, double t) {
    if (other == null) return this;
    return DColorsTheme(
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      card: Color.lerp(card, other.card, t)!,
      border: Color.lerp(border, other.border, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      mint: Color.lerp(mint, other.mint, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      logoutTile: Color.lerp(logoutTile, other.logoutTile, t)!,
    );
  }
}
