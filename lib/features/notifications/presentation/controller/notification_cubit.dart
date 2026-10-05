import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/notification_entity.dart';
import '../../domain/use_cases/get_notifications_use_case.dart';

part 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final GetNotificationsUseCase _getNotificationsUseCase;

  static const int _pageSize = 20;

  NotificationCubit(this._getNotificationsUseCase)
      : super(const NotificationState()) {
    loadFirstPage();
  }

  /// Loads (or reloads) the first page.
  Future<void> loadFirstPage() async {
    emit(state.copyWith(status: NotificationStatus.loading));
    final result = await _getNotificationsUseCase.call(
      params: const GetNotificationsParams(page: 1, pageSize: _pageSize),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(
        status: NotificationStatus.error,
        errorMessage: failure.message,
      )),
      (page) => emit(state.copyWith(
        status: NotificationStatus.loaded,
        items: page.items,
        totalCount: page.totalCount,
        unreadCount: page.unreadCount,
        currentPage: 1,
        hasMore: page.items.length < page.totalCount,
      )),
    );
  }

  /// Appends the next page when scrolling near the bottom.
  Future<void> loadMore() async {
    if (state.status == NotificationStatus.loadingMore || !state.hasMore) {
      return;
    }
    emit(state.copyWith(status: NotificationStatus.loadingMore));
    final nextPage = state.currentPage + 1;
    final result = await _getNotificationsUseCase.call(
      params: GetNotificationsParams(page: nextPage, pageSize: _pageSize),
    );
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(
        status: NotificationStatus.error,
        errorMessage: failure.message,
      )),
      (page) {
        final merged = [...state.items, ...page.items];
        emit(state.copyWith(
          status: NotificationStatus.loaded,
          items: merged,
          totalCount: page.totalCount,
          unreadCount: page.unreadCount,
          currentPage: nextPage,
          hasMore: merged.length < page.totalCount && page.items.isNotEmpty,
        ));
      },
    );
  }
}
