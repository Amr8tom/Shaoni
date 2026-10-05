part of 'notification_cubit.dart';

enum NotificationStatus { initial, loading, loadingMore, loaded, error }

extension NotificationStatusX on NotificationStatus {
  bool get isLoading => this == NotificationStatus.loading;
  bool get isLoadingMore => this == NotificationStatus.loadingMore;
  bool get isError => this == NotificationStatus.error;
  bool get isLoaded => this == NotificationStatus.loaded;
}

class NotificationState extends Equatable {
  final NotificationStatus status;
  final List<NotificationEntity> items;
  final int totalCount;
  final int unreadCount;
  final int currentPage;
  final bool hasMore;
  final String? errorMessage;

  const NotificationState({
    this.status = NotificationStatus.initial,
    this.items = const [],
    this.totalCount = 0,
    this.unreadCount = 0,
    this.currentPage = 1,
    this.hasMore = false,
    this.errorMessage,
  });

  bool get isEmpty => status.isLoaded && items.isEmpty;

  NotificationState copyWith({
    NotificationStatus? status,
    List<NotificationEntity>? items,
    int? totalCount,
    int? unreadCount,
    int? currentPage,
    bool? hasMore,
    String? errorMessage,
  }) {
    return NotificationState(
      status: status ?? this.status,
      items: items ?? this.items,
      totalCount: totalCount ?? this.totalCount,
      unreadCount: unreadCount ?? this.unreadCount,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        status,
        items,
        totalCount,
        unreadCount,
        currentPage,
        hasMore,
        errorMessage,
      ];
}
