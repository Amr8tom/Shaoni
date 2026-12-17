import 'package:flutter/material.dart';

import '../../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../../core/constants/app_sizes.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../common/widgets/forms/form_styles.dart';

class DDropdownField extends StatelessWidget {
  const DDropdownField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.items,
    required this.onChanged,
    this.value,
    this.validator,
  });

  final String? label;
  final String hint;
  final IconData icon;
  final List<DropdownMenuItem<String>> items;
  final ValueChanged<String?> onChanged;
  final String? value;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        label?.trim() == ''
            ? const Sizer()
            : Padding(
                padding: EdgeInsets.only(bottom: AppSizes.xs * 2),
                child: Text(
                  label!,
                  style: DFormStyles.label(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
        DropdownButtonFormField<String>(
          value: (value != null && value!.isNotEmpty) ? value : null,
          items: items,
          onChanged: onChanged,
          validator: validator,
          isExpanded: true,
          style: DFormStyles.value(context),
          icon: Icon(
            Icons.keyboard_arrow_down_rounded,
            color: ColorRes.textNavy,
            size: AppSizes.iconMd * 0.83,
          ),
          dropdownColor: ColorRes.white,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
          decoration: InputDecoration(
            isDense: true,
            hintText: hint,
            hintStyle: DFormStyles.hint(context),
            // prefixIcon: Padding(
            //   padding: EdgeInsets.symmetric(horizontal: AppSizes.padding * 0.8),
            //   child: Icon(
            //     icon,
            //     size: AppSizes.iconMd,
            //     // color: ColorRes.primary,
            //   ),
            // ),
            prefixIconConstraints: BoxConstraints(
              minWidth: AppSizes.iconLg,
              minHeight: AppSizes.iconLg,
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.padding,
              vertical: AppSizes.padding * 0.8,
            ),
            filled: true,
            fillColor: ColorRes.surfaceLight,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusField),
              borderSide: const BorderSide(color: ColorRes.borderLight),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusField),
              borderSide: const BorderSide(color: ColorRes.borderLight),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusField),
              borderSide: const BorderSide(color: ColorRes.primary),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusField),
              borderSide: const BorderSide(color: ColorRes.rejectedRed),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppSizes.borderRadiusField),
              borderSide: const BorderSide(color: ColorRes.rejectedRed),
            ),
          ),
        ),
      ],
    );
  }
}
