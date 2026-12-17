import 'package:flutter/material.dart';

import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/colors.dart';

/// Shared text styles of the request forms (new design).
class DFormStyles {
  DFormStyles._();

  /// Small grey label above a field / group ("نوع الإجازة", "المرفقات" ...)
  static TextStyle? label(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall?.copyWith(
            color: ColorRes.textNavy.withValues(alpha: 0.6),
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.iconXs,
          );

  /// Value typed / picked inside a field
  static TextStyle? value(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall?.copyWith(
            color: ColorRes.textNavy,
            fontWeight: FontWeight.w400,
            fontSize: AppSizes.iconXs,
          );

  /// Placeholder inside an empty field
  static TextStyle? hint(BuildContext context) =>
      Theme.of(context).textTheme.bodySmall?.copyWith(
            color: ColorRes.textNavy.withValues(alpha: 0.6),
            fontWeight: FontWeight.w500,
            fontSize: AppSizes.iconXs,
          );
}
