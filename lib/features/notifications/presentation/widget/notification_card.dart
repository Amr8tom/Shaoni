import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../../../core/extensions/theme_extension.dart';
import '../../../../generated/l10n.dart';
import '../../domain/entities/notification_entity.dart';

/// One notification: red bell, title, related request and the message.
class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.notification});

  final NotificationEntity notification;

  bool get _isAr => S.current.localeee != 'en';

  String get _title => _pick(notification.titleAr, notification.titleEn);

  String get _message => _pick(notification.messageAr, notification.messageEn);

  /// Current language first, the other one if it's empty
  String _pick(String ar, String en) =>
      _isAr ? (ar.isNotEmpty ? ar : en) : (en.isNotEmpty ? en : ar);

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final requestId = notification.relatedRequestId;

    return Container(
      padding: EdgeInsets.all(AppSizes.screenPadding),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(AppSizes.borderRadiusIcon),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          /// Red bell
          Container(
            width: AppSizes.homeIconTileSize,
            height: AppSizes.homeIconTileSize,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: ColorRes.rejectedRed.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: SvgPicture.asset(
              AssetRes.notificationBellIcon,
              width: AppSizes.iconSm,
              height: AppSizes.iconSm,
            ),
          ),
          const Sizer(width: 12),

          /// Title, request, message
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _title,
                  style: textTheme.bodySmall?.copyWith(
                    color: context.colors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: AppSizes.iconXs,
                  ),
                ),
                if (requestId != null)
                  Text(
                    '#$requestId',
                    textDirection: TextDirection.ltr,
                    style: textTheme.bodySmall?.copyWith(
                      color: context.colors.primary,
                      fontSize: AppSizes.iconXs,
                    ),
                  ),
                if (_message.isNotEmpty)
                  Text(
                    _message,
                    style: textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                      fontSize: AppSizes.iconXs * 0.83,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
