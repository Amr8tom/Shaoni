import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/features/human_resources/presentation/attendance/widget/attendance_missing_item.dart';
import '../../../../../common/widgets/appbar/header_app_bar.dart';
import '../../../../../core/constants/colors.dart';
import '../../../../../core/service_locator/service_locator.dart';
import '../../../../../generated/l10n.dart';
import '../controller/attendance/attendance_cubit.dart';

class MissingAttendanceHistoryScreen extends StatelessWidget {
  const MissingAttendanceHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => serviceLocator<AttendanceCubit>(),
      child: Scaffold(
        backgroundColor: ColorRes.grey6,
        appBar: DHeaderAppBar(
          title: S.current.attendanceHistories,
          showBackButton: true,
          showNotification: false,
        ),
        body: const AttendanceMissingItem(),
      ),
    );
  }
}
