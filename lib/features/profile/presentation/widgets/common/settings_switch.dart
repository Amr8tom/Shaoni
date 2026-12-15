import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/extensions/theme_extension.dart';

/// Small pill switch from the design.
/// [onChanged] null = read only (still shows its real value).
class SettingsSwitch extends StatelessWidget {
  const SettingsSwitch({
    super.key,
    required this.value,
    this.onChanged,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final trackColor = value
        ? context.colors.primary
        : (context.isDarkTheme
            ? context.colors.border
            : ColorRes.switchOffGrey);
    final knobSize = AppSizes.iconXs + 2.w;

    return GestureDetector(
      onTap: onChanged == null ? null : () => onChanged!(!value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: AppSizes.settingsSwitchWidth,
        height: AppSizes.settingsSwitchHeight,
        padding: EdgeInsets.symmetric(horizontal: 3.w),
        decoration: BoxDecoration(
          color: trackColor,
          borderRadius: BorderRadius.circular(AppSizes.settingsSwitchHeight),
        ),

        /// Knob moves to the end side when on
        child: AnimatedAlign(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          alignment: value
              ? AlignmentDirectional.centerEnd
              : AlignmentDirectional.centerStart,
          child: Container(
            width: knobSize,
            height: knobSize,
            decoration: const BoxDecoration(
              color: ColorRes.white,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}
