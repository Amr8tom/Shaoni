import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:shaoni/generated/l10n.dart';
import '../../../../core/constants/app_sizes.dart';
import '../../../../core/constants/asset_resources.dart';
import '../../../../core/constants/colors.dart';
import '../../domain/entities/notification_entity.dart';

class NotificationCard extends StatelessWidget {
  final NotificationEntity notification;
  final bool isExpanded;
  final VoidCallback onTap;

  const NotificationCard({
    super.key,
    required this.notification,
    required this.isExpanded,
    required this.onTap,
  });

  bool get _isAr => S.current.localeee != 'en';

  String get _title => _isAr
      ? (notification.titleAr.isNotEmpty
          ? notification.titleAr
          : notification.titleEn)
      : (notification.titleEn.isNotEmpty
          ? notification.titleEn
          : notification.titleAr);

  String get _message => _isAr
      ? (notification.messageAr.isNotEmpty
          ? notification.messageAr
          : notification.messageEn)
      : (notification.messageEn.isNotEmpty
          ? notification.messageEn
          : notification.messageAr);

  String get _formattedDate {
    final parsed = DateTime.tryParse(notification.createdAt);
    if (parsed == null) return notification.createdAt;
    return DateFormat('yyyy-MM-dd • hh:mm a').format(parsed.toLocal());
  }

  @override
  Widget build(BuildContext context) {
    final isUnread = !notification.isRead;

    return Padding(
      padding: EdgeInsets.only(bottom: AppSizes.padding),
      child: Container(
        decoration: BoxDecoration(
          color: isUnread
              ? ColorRes.primary.withValues(alpha: 0.05)
              : ColorRes.white,
          borderRadius: BorderRadius.circular(AppSizes.borderRadiusMd),
          border: isUnread
              ? Border.all(color: ColorRes.primary.withValues(alpha: 0.25))
              : null,
          boxShadow: [
            BoxShadow(
              color: ColorRes.grey.withValues(alpha: 0.2),
              blurRadius: AppSizes.xs,
              offset: Offset(0, AppSizes.xs / 2),
            ),
          ],
        ),
        child: Theme(
          data: Theme.of(context).copyWith(
            dividerColor: ColorRes.transparent,
            expansionTileTheme: ExpansionTileThemeData(
              tilePadding: EdgeInsets.all(AppSizes.padding),
              childrenPadding: EdgeInsets.zero,
            ),
          ),
          child: ExpansionTile(
            leading: Container(
              height: AppSizes.heightcontainer * 2,
              padding: EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: ColorRes.primary,
                shape: BoxShape.circle,
              ),
              child: SvgPicture.asset(
                AssetRes.notificationIcon,
                width: AppSizes.iconSmall,
                height: AppSizes.iconSmall,
              ),
            ),
            initiallyExpanded: isExpanded,
            onExpansionChanged: (_) => onTap(),
            tilePadding: EdgeInsets.symmetric(
              horizontal: AppSizes.md,
              vertical: AppSizes.sm / 2,
            ),
            title: Text(
              _title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: isExpanded ? ColorRes.primary : ColorRes.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
              maxLines: 2,
            ),
            subtitle: Padding(
              padding: EdgeInsets.only(top: AppSizes.xs / 2),
              child: Text(
                _formattedDate,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: ColorRes.grey,
                      fontSize: 11,
                    ),
              ),
            ),
            trailing: Container(
              width: AppSizes.iconMd,
              height: AppSizes.iconMd,
              padding: EdgeInsets.all(AppSizes.xs / 1.5),
              decoration: BoxDecoration(
                color: ColorRes.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(AppSizes.borderRadiusSm),
              ),
              child: Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down_outlined,
                color: ColorRes.black,
                size: AppSizes.iconMd,
              ),
            ),
            iconColor: ColorRes.transparent,
            collapsedIconColor: ColorRes.transparent,
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsets.all(AppSizes.sm),
                padding: EdgeInsets.all(AppSizes.md),
                child: Text(
                  _message,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: ColorRes.black,
                        height: 1.5,
                        fontSize: 13,
                      ),
                  maxLines: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
