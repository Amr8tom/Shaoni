import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';

/// Big green button of the auth screens (spinner while [isLoading]).
class AuthSubmitButton extends StatelessWidget {
  const AuthSubmitButton({
    super.key,
    required this.label,
    required this.onTap,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.borderRadiusLg);

    return Material(
      color: ColorRes.primary,
      borderRadius: radius,
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: radius,
        child: SizedBox(
          height: AppSizes.splashButtonHeight,
          child: Center(
            child: isLoading
                ? SizedBox(
                    width: AppSizes.iconMd,
                    height: AppSizes.iconMd,
                    child: const CircularProgressIndicator(
                      color: ColorRes.white,
                      strokeWidth: 2.5,
                    ),
                  )
                : Text(
                    label,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: ColorRes.white,
                          fontWeight: FontWeight.w500,
                          fontSize: AppSizes.fontSizeSm,
                        ),
                  ),
          ),
        ),
      ),
    );
  }
}
