import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';

/// Label + rounded grey field (login / new password).
/// [isPassword] hides the text and adds the eye button to show it.
class AuthInputField extends StatefulWidget {
  const AuthInputField({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.isPassword = false,
    this.keyboardType,
    this.textInputAction,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  State<AuthInputField> createState() => _AuthInputFieldState();
}

class _AuthInputFieldState extends State<AuthInputField> {
  late bool _obscure = widget.isPassword;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final radius = BorderRadius.circular(AppSizes.borderRadiusXLg);
    OutlineInputBorder border(Color color) => OutlineInputBorder(
          borderRadius: radius,
          borderSide: BorderSide(color: color),
        );
    final iconSize = AppSizes.iconSm;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: textTheme.bodyMedium?.copyWith(
            color: ColorRes.textNavy,
            fontSize: AppSizes.iconSm * 0.875,
          ),
        ),
        const Sizer(height: 8),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          obscureText: _obscure,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          style: textTheme.bodySmall?.copyWith(
            color: ColorRes.textNavy,
            fontSize: AppSizes.iconXs,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: ColorRes.surfaceLight,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(
              horizontal: AppSizes.screenPadding,
              vertical: AppSizes.padding * 0.8,
            ),
            border: border(ColorRes.borderLight),
            enabledBorder: border(ColorRes.borderLight),
            focusedBorder: border(ColorRes.primary),
            errorBorder: border(ColorRes.rejectedRed),
            focusedErrorBorder: border(ColorRes.rejectedRed),

            /// Eye button (password only)
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () => setState(() => _obscure = !_obscure),
                    icon: SvgPicture.asset(
                      AssetRes.authEyeIcon,
                      width: iconSize,
                      height: iconSize,
                      colorFilter: ColorFilter.mode(
                        _obscure ? ColorRes.textHint : ColorRes.primary,
                        BlendMode.srcIn,
                      ),
                    ),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
