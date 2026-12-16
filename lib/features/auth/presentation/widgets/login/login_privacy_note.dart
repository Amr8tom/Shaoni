import 'package:flutter/material.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/routing/route_names.dart';
import '../../../../../generated/l10n.dart';

/// "By continuing you agree to our privacy policy" under the login button.
/// The privacy policy part opens the terms & conditions screen.
class LoginPrivacyNote extends StatelessWidget {
  const LoginPrivacyNote({super.key});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall?.copyWith(
          color: ColorRes.textHint,
          fontWeight: FontWeight.w500,
          fontSize: AppSizes.iconXs,
        );

    return Text.rich(
      textAlign: TextAlign.center,
      TextSpan(
        style: style,
        children: [
          TextSpan(text: '${S.current.byContinuingYouAgreeToOur} '),
          WidgetSpan(
            alignment: PlaceholderAlignment.baseline,
            baseline: TextBaseline.alphabetic,
            child: GestureDetector(
              onTap: () =>
                  context.pushNamed(DRoutesName.termsAndConditionRoute),
              child: Text(
                S.current.privacyPolicy,
                style: style?.copyWith(
                  color: ColorRes.primary,
                  decoration: TextDecoration.underline,
                  decorationColor: ColorRes.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
