import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';
import '../../controller/home_cubit.dart';
import 'leave_balance_info.dart';
import 'leave_balance_ring.dart';
import 'leave_card_circles.dart';
import 'leave_request_button.dart';

/// Green annual leave balance card (remaining days, used days, ring, button).
class LeaveBalanceCard extends StatelessWidget {
  const LeaveBalanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HomeCubit, HomeState>(
      buildWhen: (previous, current) =>
          previous.annualLeaveBalance != current.annualLeaveBalance,
      builder: (context, state) {
        final balance = state.annualLeaveBalance;
        final total = balance?.totalDays ?? 0;
        final remaining = balance?.remainingDays ?? 0;
        final used = balance?.usedDays ?? 0;

        return Container(
          height: AppSizes.leaveCardHeight,
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            gradient: ColorRes.leaveBalanceGradient,
            borderRadius: BorderRadius.circular(AppSizes.borderRadiusXLg),
          ),
          child: Stack(
            children: [
              /// Decorative rings
              const Positioned.fill(child: LeaveCardCircles()),

              /// Content
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSizes.padding * 1.4,
                  AppSizes.padding * 1.4,
                  AppSizes.padding * 1.4,
                  AppSizes.padding * 1.1,
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Expanded(
                            child: LeaveBalanceInfo(
                              remaining: remaining,
                              used: used,
                            ),
                          ),
                          LeaveBalanceRing(
                            progress: total > 0 ? remaining / total : 0,
                          ),
                        ],
                      ),
                    ),
                    const LeaveRequestButton(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
