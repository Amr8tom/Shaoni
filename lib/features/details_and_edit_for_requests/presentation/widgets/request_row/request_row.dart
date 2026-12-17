import 'package:flutter/material.dart';
import 'package:shaoni/core/utils/helpers/service_display_name.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/extensions/theme_extension.dart';
import '../../../../../generated/l10n.dart';
import '../../../../home/presentation/widgets/common/request_service_icon.dart';
import '../../../../home/presentation/widgets/common/request_status_badge.dart';
import '../../../../home/presentation/widgets/common/request_status_style.dart';
import '../../../domain/entities/request_with_stage.dart';
import '../../helpers/request_row_info.dart';

/// One request row (home latest requests + my requests list):
/// service icon, name, info line, status badge and request number.
class RequestRow extends StatelessWidget {
  const RequestRow({
    super.key,
    required this.item,
    required this.onTap,
    this.showDetails = false,
  });

  final RequestWithStage item;
  final VoidCallback onTap;

  /// true = "with X for 1d 4h · date",
  /// false = the date (+ elapsed time for active requests)
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final isEn = S.current.localeee == 'en';
    final serviceName = serviceDisplayName(
      nameAr: item.service?.nameAr,
      nameEn: item.service?.nameEn,
      code: item.service?.code,
    );
    final statusName = isEn
        ? item.currentStatus?.nameEn ?? ''
        : item.currentStatus?.nameAr ?? '';
    final info = showDetails
        ? RequestRowInfo.details(item)
        : RequestRowInfo.dateWithElapsed(item);

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.padding * 1.25),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RequestServiceIcon(service: item.service),
            const Sizer(width: 12),

            /// Name, info line, status
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    serviceName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: context.colors.textPrimary,
                      fontSize: AppSizes.iconXs,
                    ),
                  ),
                  Text(
                    info,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(
                      color: context.colors.textSecondary,
                      fontSize: AppSizes.fontSizeTiny,
                    ),
                  ),
                  const Sizer(height: 6),
                  if (statusName.isNotEmpty)
                    RequestStatusBadge(
                      label: statusName,
                      color: RequestStatusStyle.colorFor(item.currentStatus),
                    ),
                ],
              ),
            ),

            /// Request number + arrow
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  item.request?.requestNumber ?? '',
                  style: textTheme.bodySmall?.copyWith(
                    color: context.colors.textSecondary,
                    fontWeight: FontWeight.w500,
                    fontSize: AppSizes.iconXs * 0.83,
                  ),
                ),
                const Sizer(height: 8),
                Transform.flip(
                  flipX: isEn,
                  child: SvgPicture.asset(
                    AssetRes.homeRowChevronIcon,
                    width: AppSizes.iconMd * 0.83,
                    height: AppSizes.iconMd * 0.83,
                    colorFilter: ColorFilter.mode(
                      context.colors.textPrimary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
