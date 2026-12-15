import 'package:flutter/material.dart';
import 'package:shaoni/core/constants/app_sizes.dart';
import 'package:shaoni/core/extensions/navigation_extension.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:shaoni/generated/l10n.dart';

import '../../../../core/routing/service_route_resolver.dart';

/// Employee "تعديل" button: opens the update form of the request's service.
class UpdateRequestButton extends StatelessWidget {
  final String requestID;
  final String serviceType;

  const UpdateRequestButton({
    super.key,
    required this.requestID,
    required this.serviceType,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSizes.borderRadiusIcon);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSizes.screenPadding),
      child: Material(
        color: context.colors.surface,
        borderRadius: radius,
        child: InkWell(
          borderRadius: radius,
          onTap: () => context.pushNamed(
            ServiceRouteResolver.updateRouteFor(serviceType),
            arguments: {'requestId': int.tryParse(requestID)},
          ),
          child: Container(
            height: AppSizes.actionButtonHeight,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: radius,
              border: Border.all(color: context.colors.border),
            ),
            child: Text(
              S.current.requestEdit,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: context.colors.textSecondary,
                    fontSize: AppSizes.iconSm * 0.875,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
