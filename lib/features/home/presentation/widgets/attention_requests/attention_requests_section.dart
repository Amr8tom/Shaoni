import 'package:flutter/material.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/asset_resources.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../generated/l10n.dart';
import '../common/home_section_header.dart';
import '../common/request_service_icon.dart';
import 'attention_actions.dart';
import 'attention_request_card.dart';
import 'requester_initials.dart';

/// "Needs your attention" section. UI only for now (matches the Figma design):
/// a substitute request waiting for approval and a returned exit permission.
/// Replace the cards with real data and wire the actions when the API is ready.
class AttentionRequestsSection extends StatelessWidget {
  const AttentionRequestsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      /// Request waiting for my approval
      AttentionRequestCard(
        leading: RequesterInitials(name: S.current.homeSampleRequesterName),
        title: S.current.homeSampleSubstituteTitle,
        subtitle: S.current.homeSampleSubstituteSubtitle,
        trailing: const ApproveRejectActions(),
      ),

      /// My request that was returned to me to edit
      AttentionRequestCard(
        leading: const RequestServiceIcon(
          service: null,
          backgroundColor: ColorRes.peachLight,
          iconPath: AssetRes.homeReturnedIcon,
        ),
        title: S.current.homeSampleReturnedTitle,
        subtitle: S.current.homeSampleReturnedNumber,
        trailing: const EditRequestAction(),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        HomeSectionHeader(
          title: S.current.homeNeedsYourAttention,
          count: cards.length,
        ),
        const Sizer(height: 16),
        for (int i = 0; i < cards.length; i++) ...[
          if (i > 0) const Sizer(height: 10),
          cards[i],
        ],
      ],
    );
  }
}
