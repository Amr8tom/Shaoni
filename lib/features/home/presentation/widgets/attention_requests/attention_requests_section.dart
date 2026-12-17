import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/extensions/theme_extension.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/utils/enums/general_status.dart';
import '../../../../../generated/l10n.dart';
import '../../../domain/entities/needs_attention_item.dart';
import '../../controller/needs_attention/needs_attention_cubit.dart';
import '../common/home_section_header.dart';
import 'attention_items_list.dart';

/// "Needs your attention": requests waiting on the user (GET /NeedsAttention).
class AttentionRequestsSection extends StatelessWidget {
  const AttentionRequestsSection({super.key});

  /// Placeholder cards for the loading skeleton
  static const List<NeedsAttentionItem> _skeletonItems = [
    NeedsAttentionItem(
      type: NeedsAttentionType.managerApproval,
      requestId: -1,
      titleAr: 'طلب بديل من موظف الشركة',
      titleEn: 'Replacement request from employee',
      subtitleAr: 'تغطية 13-11-2026',
      subtitleEn: 'Cover 2026-11-13',
    ),
    NeedsAttentionItem(
      type: NeedsAttentionType.returnedForEdit,
      requestId: -2,
      titleAr: 'مُعاد: إذن خروج',
      titleEn: 'Returned: Exit permission',
      subtitleAr: 'EP-1042',
      subtitleEn: 'EP-1042',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NeedsAttentionCubit, NeedsAttentionState>(
      listenWhen: (previous, current) =>
          previous.actionResult != current.actionResult &&
          current.actionResult != NeedsAttentionActionResult.none,
      listener: _showActionResult,
      builder: (context, state) {
        final isLoading = state.status.isLoading ||
            (state.status.isInitialized && state.data == null);

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HomeSectionHeader(
              title: S.current.homeNeedsYourAttention,
              count: state.status.isSuccess ? state.totalCount : null,
            ),
            const Sizer(height: 16),
            if (isLoading)
              const Skeletonizer(
                child: AttentionItemsList(items: _skeletonItems),
              )
            else if (state.status.isError)
              _SectionMessage(
                text: S.current.error,
                onTap: context.read<NeedsAttentionCubit>().load,
              )
            else if (state.items.isEmpty)
              _SectionMessage(text: S.current.homeAttentionEmpty)
            else
              AttentionItemsList(
                items: state.items,
                actingRequestId: state.actingRequestId,
              ),
          ],
        );
      },
    );
  }

  void _showActionResult(BuildContext context, NeedsAttentionState state) {
    final (message, color) = switch (state.actionResult) {
      NeedsAttentionActionResult.approved => (
          S.current.homeAttentionApproved,
          ColorRes.success,
        ),
      NeedsAttentionActionResult.rejected => (
          S.current.homeAttentionRejected,
          ColorRes.success,
        ),
      _ => (
          (state.actionMessage?.trim().isNotEmpty ?? false)
              ? state.actionMessage!
              : S.current.error,
          ColorRes.staticRedColor,
        ),
    };

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

/// Small centered text (empty state, or the error with tap to retry).
class _SectionMessage extends StatelessWidget {
  const _SectionMessage({required this.text, this.onTap});

  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: AppSizes.padding),
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: context.colors.textHint,
                fontSize: AppSizes.iconXs,
              ),
        ),
      ),
    );
  }
}
