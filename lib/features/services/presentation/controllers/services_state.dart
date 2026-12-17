part of 'services_cubit.dart';

final class ServicesState extends Equatable {
  final GeneralStatus status;
  final List<Service>? services;
  final List<Service>? hrServices;
  final List<Service>? studyServices;
  final List<Service>? purchasesServices;
  final List<Service>? salariesServices;
  final List<Service>? reservationsServices;
  final List<Service>? leavesServices;

  /// Selected category chip
  final ServicesCategory selectedCategory;

  /// Text typed in the search field
  final String searchText;

  /// Favourite services (saved on the phone) and the "favourites only" filter
  final List<String> favouriteKeys;
  final bool showFavouritesOnly;

  const ServicesState({
    this.status = GeneralStatus.initialized,
    this.services,
    this.hrServices,
    this.studyServices,
    this.purchasesServices,
    this.leavesServices,
    this.salariesServices,
    this.reservationsServices,
    this.selectedCategory = ServicesCategory.all,
    this.searchText = '',
    this.favouriteKeys = const [],
    this.showFavouritesOnly = false,
  });

  /// Id used to save a service as favourite
  static String favouriteKeyOf(Service service) =>
      service.code ?? service.nameEn ?? '${service.id}';

  bool isFavourite(Service service) =>
      favouriteKeys.contains(favouriteKeyOf(service));

  /// Services of the selected category, filtered by the search text
  List<Service> get filteredServices {
    final list = switch (selectedCategory) {
      ServicesCategory.all => services ?? [],
      ServicesCategory.repositories => purchasesServices ?? [],
      ServicesCategory.humanResources => hrServices ?? [],
      ServicesCategory.salaries => salariesServices ?? [],
      ServicesCategory.registration => reservationsServices ?? [],
      ServicesCategory.study => studyServices ?? [],
      ServicesCategory.leaves => leavesServices ?? [],
    };

    final shown = showFavouritesOnly ? list.where(isFavourite).toList() : list;

    final query = searchText.trim().toLowerCase();
    if (query.isEmpty) return shown;

    return shown
        .where((service) =>
            (service.nameAr ?? '').toLowerCase().contains(query) ||
            (service.nameEn ?? '').toLowerCase().contains(query) ||
            serviceDisplayName(
              nameAr: service.nameAr,
              nameEn: service.nameEn,
              code: service.code,
            ).toLowerCase().contains(query))
        .toList();
  }

  /// copy with method
  ServicesState copyWith({
    GeneralStatus? status,
    List<Service>? services,
    List<Service>? hrServices,
    List<Service>? studyServices,
    List<Service>? purchasesServices,
    List<Service>? salariesServices,
    List<Service>? reservationsServices,
    List<Service>? leavesServices,
    ServicesCategory? selectedCategory,
    String? searchText,
    List<String>? favouriteKeys,
    bool? showFavouritesOnly,
  }) {
    return ServicesState(
      favouriteKeys: favouriteKeys ?? this.favouriteKeys,
      showFavouritesOnly: showFavouritesOnly ?? this.showFavouritesOnly,
      status: status ?? this.status,
      services: services ?? this.services,
      hrServices: hrServices ?? this.hrServices,
      studyServices: studyServices ?? this.studyServices,
      purchasesServices: purchasesServices ?? this.purchasesServices,
      salariesServices: salariesServices ?? this.salariesServices,
      reservationsServices: reservationsServices ?? this.reservationsServices,
      leavesServices: leavesServices ?? this.leavesServices,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchText: searchText ?? this.searchText,
    );
  }

  @override
  List<Object?> get props => [
        status,
        services,
        hrServices,
        studyServices,
        purchasesServices,
        salariesServices,
        reservationsServices,
        leavesServices,
        selectedCategory,
        favouriteKeys,
        showFavouritesOnly,
        searchText,
      ];
}
