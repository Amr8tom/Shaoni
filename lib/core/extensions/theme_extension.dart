import 'package:flutter/material.dart';

import '../theme/custom_themes/colors_theme.dart';

extension ThemeContextExtension on BuildContext {
  /// Light / dark colors of the current theme
  DColorsTheme get colors =>
      Theme.of(this).extension<DColorsTheme>() ?? DColorsTheme.light;

  bool get isDarkTheme => Theme.of(this).brightness == Brightness.dark;
}
