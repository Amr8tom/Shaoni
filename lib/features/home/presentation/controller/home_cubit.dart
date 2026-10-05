import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/local_storage/session_storage/session_storage.dart';
import 'package:shaoni/features/home/domain/use_cases/get_all_status_counts_use_case.dart';
import 'package:shaoni/features/home/domain/use_cases/get_annual_leave_balance_use_case.dart';
import 'package:shaoni/features/home/domain/use_cases/get_request_chart_data_use_case.dart';

import '../../../../core/utils/enums/general_status.dart';
import '../../../../core/utils/usecases/base_usecase.dart';
import '../../../navigation/domain/entity/user_entity.dart';
import '../../domain/entities/all_status_count.dart';
import '../../domain/entities/annual_leave_balance.dart';
import '../../domain/entities/request_chart_data.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetAllStatusCountsUseCase _allStatusCountsUseCase;
  final GetAnnualLeaveBalanceUseCase _getAnnualLeaveBalanceUseCase;
  final GetRequestChartDataUseCase _getRequestChartDataUseCase;
  final SessionStorage _sessionStorage;

  HomeCubit(
    this._allStatusCountsUseCase,
    this._getAnnualLeaveBalanceUseCase,
    this._getRequestChartDataUseCase,
    this._sessionStorage,
  ) : super(const HomeState(requestsStatus: {})) {
    getAllStatusCounts();
    getAnnualLeaveBalance();
    getRequestChartData();
  }

  /// Fetches the request chart data.
  ///
  /// On a fresh launch the employee id is not in session storage yet (it is
  /// saved only after the user profile loads), so the navigation screen passes
  /// the freshly loaded [userId] directly. When omitted we fall back to the
  /// persisted employee id (returning users / cached path).
  Future<void> getRequestChartData({int? userId}) async {
    final id = (userId != null && userId != 0)
        ? userId
        : int.tryParse(_sessionStorage.employeeId ?? '0') ?? 0;
    if (id == 0) return;
    final result = await _getRequestChartDataUseCase.call(
      params: GetRequestChartDataParams(userId: id),
    );
    if (isClosed) return;
    result.fold(
      (failure) {},
      (data) => emit(state.copyWith(requestChartData: data)),
    );
  }

  Future<void> getAnnualLeaveBalance() async {
    final result = await _getAnnualLeaveBalanceUseCase.call(params: NoParams());
    if (isClosed) return;
    result.fold(
      (failure) {},
      (balance) => emit(state.copyWith(annualLeaveBalance: balance)),
    );
  }

  Future getAllStatusCounts() async {
    emit(state.copyWith(status: GeneralStatus.loading, requestsStatus: {}));
    final result = await _allStatusCountsUseCase.call(params: NoParams());
    if (isClosed) return;
    result.fold(
      (failure) {
        emit(state.copyWith(status: GeneralStatus.error));
      },
      (data) {
        final Map<String, String> updatedStatus = {};
        for (var element in data) {
          if (element.statusCounts != null) {
            for (var e in element.statusCounts!) {
              final name = e.nameEn?.trim();
              if (name != null && name.isNotEmpty) {
                final currentCount =
                    int.tryParse(updatedStatus[name] ?? '0') ?? 0;
                final newCount = (e.count ?? 0) + currentCount;
                updatedStatus[name] = newCount.toString();
              }
            }
          }
        }
        emit(state.copyWith(
          status: GeneralStatus.success,
          allStatusCounts: data,
          requestsStatus: updatedStatus,
        ));
      },
    );
  }
}
