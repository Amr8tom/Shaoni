part of 'my_requests_cubit.dart';

/// Which list the my requests tab shows (manager / kafeel get the extra ones)
enum RequestsSource { mine, submitted, kafeel }

/// Status tabs of the my requests tab
enum RequestsStatusTab { all, active, completed, drafts }

final class MyRequestsState extends Equatable {
  final MyRequestsStatus status;
  final RequestWithStage? requestDetails;
  final AllRequestsWithStages? userRequests;
  final AllRequestsWithStages? managerRequests;
  final AllRequestsWithStages? kafeelRequests;
  final List<RequestWithStage>
      itemsManager; // Keep this non-nullable with a default []
  final List<RequestWithStage>
      itemsUser; // Keep this non-nullable with a default []
  final List<RequestWithStage>
      itemsKafeel; // Keep this non-nullable with a default []
  final String? selectedServiceCode;

  /// Ordered workflow statuses (server names) for the currently viewed
  /// request's service, used to label the stage stepper like the website.
  final List<Status>? serviceStatuses;

  /// My requests tab (new design)
  final RequestsSource source;
  final RequestsStatusTab statusTab;
  final String searchText;
  final bool isSearchOpen;

  const MyRequestsState({
    this.source = RequestsSource.mine,
    this.statusTab = RequestsStatusTab.all,
    this.searchText = '',
    this.isSearchOpen = false,
    this.status = MyRequestsStatus.initialized,
    this.itemsUser = const [],
    this.itemsManager = const [],
    this.itemsKafeel = const [],
    this.userRequests,
    this.requestDetails,
    this.managerRequests,
    this.kafeelRequests,
    this.selectedServiceCode,
    this.serviceStatuses,
  });

  MyRequestsState copyWith({
    MyRequestsStatus? status,
    List<RequestWithStage>? itemsManager,
    List<RequestWithStage>? itemsUser,
    List<RequestWithStage>? itemsKafeel,
    AllRequestsWithStages? managerRequests,
    AllRequestsWithStages? kafeelRequests,
    AllRequestsWithStages? userRequests,
    RequestWithStage? requestDetails,
    String? selectedServiceCode,
    List<Status>? serviceStatuses,
    RequestsSource? source,
    RequestsStatusTab? statusTab,
    String? searchText,
    bool? isSearchOpen,
  }) {
    return MyRequestsState(
      source: source ?? this.source,
      statusTab: statusTab ?? this.statusTab,
      searchText: searchText ?? this.searchText,
      isSearchOpen: isSearchOpen ?? this.isSearchOpen,
      status: status ?? this.status,
      userRequests: userRequests ?? this.userRequests,
      managerRequests: managerRequests ?? this.managerRequests,
      kafeelRequests: kafeelRequests ?? this.kafeelRequests,
      itemsManager: itemsManager ?? this.itemsManager,
      itemsKafeel: itemsKafeel ?? this.itemsKafeel,
      requestDetails: requestDetails ?? this.requestDetails,
      itemsUser: itemsUser ?? this.itemsUser,
      selectedServiceCode: selectedServiceCode ?? this.selectedServiceCode,
      serviceStatuses: serviceStatuses ?? this.serviceStatuses,
    );
  }

  /// Getters for filtered items
  List<RequestWithStage> get filteredItemsUser {
    if (selectedServiceCode == null) return itemsUser;
    return itemsUser
        .where((item) => item.service?.nameEn == selectedServiceCode)
        .toList();
  }

  List<RequestWithStage> get filteredItemsManager {
    if (selectedServiceCode == null) return itemsManager;
    return itemsManager
        .where((item) => item.service?.nameEn == selectedServiceCode)
        .toList();
  }

  List<RequestWithStage> get filteredItemsKafeel {
    if (selectedServiceCode == null) return itemsKafeel;
    return itemsKafeel
        .where((item) => item.service?.nameEn == selectedServiceCode)
        .toList();
  }

  /// Requests of the selected source (service filter applied)
  List<RequestWithStage> get sourceItems {
    final items = switch (source) {
      RequestsSource.mine => filteredItemsUser,
      RequestsSource.submitted => filteredItemsManager,
      RequestsSource.kafeel => filteredItemsKafeel,
    };
    return items.where((item) => item.request?.requestNumber != null).toList();
  }

  /// Rows shown: source + status tab + search
  List<RequestWithStage> get visibleItems {
    final query = searchText.trim().toLowerCase();
    return sourceItems.where((item) {
      if (!_matchesTab(item)) return false;
      if (query.isEmpty) return true;
      return [
        item.request?.requestNumber,
        item.service?.nameAr,
        item.service?.nameEn,
        serviceDisplayName(
          nameAr: item.service?.nameAr,
          nameEn: item.service?.nameEn,
          code: item.service?.code,
        ),
      ].any((text) => (text ?? '').toLowerCase().contains(query));
    }).toList();
  }

  /// Count in the drafts tab badge
  int get draftsCount => sourceItems
      .where((item) =>
          RequestStatusGroup.of(item.currentStatus) ==
          RequestStatusGroup.drafts)
      .length;

  bool _matchesTab(RequestWithStage item) {
    final group = RequestStatusGroup.of(item.currentStatus);
    return switch (statusTab) {
      RequestsStatusTab.all => true,
      RequestsStatusTab.active => group == RequestStatusGroup.active,
      RequestsStatusTab.completed => group == RequestStatusGroup.completed,
      RequestsStatusTab.drafts => group == RequestStatusGroup.drafts,
    };
  }

  @override
  List<Object?> get props => [
        source,
        statusTab,
        searchText,
        isSearchOpen,
        status,
        userRequests,
        managerRequests,
        kafeelRequests,
        itemsManager,
        itemsUser,
        itemsKafeel,
        requestDetails,
        selectedServiceCode,
        serviceStatuses,
      ];
}

enum MyRequestsStatus {
  initialized,
  loading,
  pageLoading,
  success,
  error,
  sendRequestLoading,
  sendRequestSuccess
}

extension MyRequestsStatusExtension on MyRequestsStatus {
  bool get isInitialized => this == MyRequestsStatus.initialized;

  bool get isLoading => this == MyRequestsStatus.loading;

  bool get isSuccess => this == MyRequestsStatus.success;

  bool get isPageLoading => this == MyRequestsStatus.pageLoading;
  bool get isSendRequestLoading => this == MyRequestsStatus.sendRequestLoading;
  bool get isSendRequestSuccess => this == MyRequestsStatus.sendRequestSuccess;

  bool get isError => this == MyRequestsStatus.error;
}
