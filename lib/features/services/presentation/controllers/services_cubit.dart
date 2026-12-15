import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shaoni/core/constants/service_codes.dart';
import 'package:shaoni/core/utils/enums/general_status.dart';
import '../../../../core/utils/usecases/base_usecase.dart';
import '../../domain/entity/service.dart';
import '../../domain/entity/services_category.dart';
import '../../domain/entity/services_names.dart';
import '../../domain/use_cases/get_all_permission_services_use_case.dart';

part 'services_state.dart';

class ServicesCubit extends Cubit<ServicesState> {
  final GetAllPermissionServicesUseCase _getAllServicesUseCase;

  ServicesCubit(this._getAllServicesUseCase) : super(const ServicesState()) {
    getAllServices();
  }

  /// Search field controller
  final TextEditingController searchController = TextEditingController();

  /// Select a category chip
  void selectCategory(ServicesCategory category) =>
      emit(state.copyWith(selectedCategory: category));

  /// Filter services by the typed text (local, no API call)
  void search(String text) => emit(state.copyWith(searchText: text));

  /// Clear the search field
  void clearSearch() {
    searchController.clear();
    emit(state.copyWith(searchText: ''));
  }

  @override
  Future<void> close() {
    searchController.dispose();
    return super.close();
  }

  /// get all services
  Future getAllServices() async {
    emit(state.copyWith(status: GeneralStatus.loading));
    final result = await _getAllServicesUseCase.call(params: NoParams());
    if (isClosed) return;
    result.fold(
      (failure) => emit(state.copyWith(status: GeneralStatus.error)),
      (services) {
        _divideServicesIntoCategories(services.services);
        if (isClosed) return;
        emit(
          state.copyWith(
            status: GeneralStatus.success,
            services: services.services,
          ),
        );
      },
    );
  }

  /// Divides services into categories based on ServicesNames lists
  void _divideServicesIntoCategories(List<Service> services) {
    final hrServices = <Service>[];
    final studyServices = <Service>[];
    final purchasesServices = <Service>[];
    final salariesServices = <Service>[];
    final reservationsServices = <Service>[];
    final leavesServices = <Service>[];

    for (var service in services) {
      final serviceCode = ServiceCode.fromCode(service.nameEn);

      if (ServicesNames.hrServiceKeys.contains(serviceCode)) {
        hrServices.add(service);
      } else if (ServicesNames.studyServiceKeys.contains(serviceCode)) {
        studyServices.add(service);
      } else if (ServicesNames.productServiceKeys.contains(serviceCode)) {
        purchasesServices.add(service);
      } else if (ServicesNames.salariesServiceKeys.contains(serviceCode)) {
        salariesServices.add(service);
      } else if (ServicesNames.reservationServiceKeys.contains(serviceCode)) {
        reservationsServices.add(service);
      } else if (ServicesNames.leaveServiceKeys.contains(serviceCode)) {
        leavesServices.add(service);
      }
    }

    if (isClosed) return;
    emit(state.copyWith(
        hrServices: hrServices,
        studyServices: studyServices,
        purchasesServices: purchasesServices,
        salariesServices: salariesServices,
        reservationsServices: reservationsServices,
        leavesServices: leavesServices));
  }
}
