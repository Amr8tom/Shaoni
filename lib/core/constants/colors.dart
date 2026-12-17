import 'package:flutter/material.dart';

class ColorRes {
  ColorRes._();

  /// App Basic Colors
  // static const Color primary = Color(0xFF009D8B);
  static const Color primary = Color(0xFF005A4F);
  static const Color primaryLight = Color(0xFF404040);
  static const Color scaffoldBG = Color(0xFFE7ECED);
  static const Color lightYellow = Color(0x38FFD700);
  static const Color lightYellow2 = Color(0xFFDCBA8D);
  static const Color yellow = Color(0xFFD4962E);
  static const Color deepYellow = Color(0xFFEDC61B);
  static const Color mealSelection = Color(0x26D4962E);
  static const Color mealBorder = Color(0xFFD4962E);
  static const Color primaryBGAppBar =
      Color(0x99B91C1C); // Slightly transparent Red
  static const Color primaryDark = Color(0xFF111827); // Strong Black
  static const Color accent = Color(0xFFE5E7EB); // Light Gray

  /// Special Colors
  static const Color gold = Color(0xffDDB351); // Gold
  static const Color gold2 = Color(0xffdda051); // Gold
  static const Color silver = Color(0xff9C9C9C); // Silver
  static const Color whiteLevel = Color(0xffEBEBEB); // Light White
  static const Color staticBlueColor = Color(0xff299cdb); // Accent Blue
  static const Color staticGreenColor = Color(0xff0ab39c); // Accent Blue
  static const Color staticVioletColor = Color(0xff405189); // Accent Blue
  static const Color staticRedColor = Color(0xfff06548); // Accent Blue
  static const Color staticYellowColor = Color(0xfff7b84b); // Accent Blue

  /// App Bar & Buttons
  static const Color appBarColor = Color(0xFFB91C1C); // Match primary color
  static const Color buttonPrimary = Color(0xFFB91C1C); // Dark Red Button
  static const Color buttonSecondary = Color(0xFF111827); // Strong Black Button
  static const Color buttonDisabled = Color(0xFFC4C4C4); // Gray Disabled

  /// Background Colors
  static const Color light = Color(0xFFF6F6F6); // Soft Light
  static const Color dark = Color(0xFF111827); // Strong Black
  static const Color primaryBackground = Color(0xFF111827); // Dark Background

  /// Text Colors
  static const Color textPrimary = Color(0xFFFFFFFF); // White Text
  static const Color textSecondary = Color(0xFFE5E7EB); // Light Gray Text
  static const Color textWhite = Colors.white;

  /// Borders
  static const Color iconBorderPrimary = Color(0xFFD2A755);
  static const Color borderPrimary = Color(0xFFD9D9D9);
  static const Color borderSecondary = Color(0xFFE6E6E6);
  static const Color borderTextFormField = Color(0xFFECECEC);

  /// Error and Validation Colors
  static const Color error = Color(0xFFB91C1C);
  static const Color error2 = Color(0xFFB91C1C);
  static const Color red = Color(0xFFFF4155);
  static const Color deleteColor = Color(0xFFE18496);
  static const Color success = Color(0xFF388E3C);
  static const Color warning = Color(0xFFF57C00);
  static const Color info = Color(0xFF1976D2);

  /// Neutral Shades
  static const Color black = Color(0xFF37474F);
  static const Color realBlack = Color(0xFF232323);
  static const Color darkerGrey = Color(0xFF4F4F4F);
  static const Color darkGrey = Color(0xFF939393);
  static const Color grey = Colors.grey;

  static const Color grey2 = Color(0xFF6F7073);
  static const Color grey3 = Color(0xFFf6f4f7);
  static const Color grey6 = Color(0xfff3f3f9);
  static const Color greyForBorders = Color(0x1a292929);
  static const Color grey4 = Color(0xfff1f1f1);
  static const Color greyF707340 = Color(0x406f7073);
  static const Color grey5 = Color(0x1a6f7073);
  static Color greyShade300 = Colors.grey.shade300;
  static Color greyShade200 = Colors.grey.shade200;
  static Color greyShade400 = Colors.grey.shade400;
  static Color greyShade600 = Colors.grey.shade600;
  static const Color bgColorOfCategoryComponent = Color(0xFFFCFCFC);
  static const Color softGrey = Color(0xFFF4F4F4);
  static const Color lightGrey = Color(0xFFF1F1F1);
  static const Color white = Color(0xFFFFFFFF);
  static const Color green = Color(0xFF169A1A);

  static const Color transparent = Colors.transparent;

  /// New Home Design Colors
  static const Color primaryDeep = Color(0xFF004940);
  static const Color textNavy = Color(0xFF0B1B33);
  static const Color textHint = Color(0xFF9AA9C0);
  static const Color mintLight = Color(0xFFE2F3EF);
  static const Color borderLight = Color(0xFFE4E8EF);
  static const Color surfaceLight = Color(0xFFF5F7FA);
  static const Color pendingOrange = Color(0xFFD97706);
  static const Color peachLight = Color(0xFFFFE8D5);
  static const Color successLight = Color(0xFFDFF6E2);
  static const Color initialsBlue = Color(0xFF2563EB);
  static const Color rejectedRed = Color(0xFFDC2626);
  static const Color stageLine = Color(0xFFCDD0D5);
  static const Color cardSurface = Color(0xFFF8F9FA);
  static const Color infoBlueLight = Color(0xFFDFF0F6);
  static const Color logoutRedLight = Color(0xFFFFE6E3);
  static const Color switchOffGrey = Color(0xFFE0E0E0);

  /// Dark (black) theme colors — used through [DColorsTheme.dark]
  static const Color darkBackground = Color(0xFF0E1116);
  static const Color darkSurface = Color(0xFF1F252D);
  static const Color darkCard = Color(0xFF171C22);
  static const Color darkBorder = Color(0xFF2A313A);
  static const Color darkTextPrimary = Color(0xFFE8ECF2);
  static const Color darkTextSecondary = Color(0xFFA3ADBB);
  static const Color darkTextHint = Color(0xFF7D8897);
  static const Color darkMint = Color(0xFF133A34);
  static const Color darkPrimary = Color(0xFF1F9C8A);
  static const Color darkLogoutRed = Color(0xFF3A1D1D);

  /// Gradient Colors
  static const Gradient linerGradient = LinearGradient(
    begin: Alignment(0, 0),
    end: Alignment(0.707, -0.707),
    colors: [
      Color(0xFFB91C1C), // Dark Red
      Color(0xFF111827), // Strong Black
    ],
  );

  /// Home leave balance card gradient
  static const Gradient leaveBalanceGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDeep, primary],
  );

  /// Gradient Lists
  static const List<Color> giftGrad = [
    Colors.yellow,
    Colors.yellow,
    Colors.yellow,
    ColorRes.primary,
    ColorRes.primary,
    ColorRes.primary,
  ];
  static const List<Color> langGrad = [
    Colors.white,
    ColorRes.primaryLight,
    ColorRes.primary,
  ];
  static const List<Color> pointsGrad = [
    ColorRes.primary,
    ColorRes.primary,
    Colors.yellow,
  ];
  static const List<Color> profileGrad = [
    ColorRes.primary,
    ColorRes.primary,
    ColorRes.white,
  ];

  /// Gift Status Gradients
  static const List<Color> pendinggrad = [
    Colors.grey,
    Colors.yellow,
  ];
  static const List<Color> refusedGrad = [Colors.grey, Colors.red];
  // static const List<Color> acceptedGrad = [
  // Colors.grey,
  // Colors.green,
  // ];
}
