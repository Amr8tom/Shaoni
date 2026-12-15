import '../../../../generated/l10n.dart';
import '../../domain/entity/services_category.dart';

/// Localized chip title for each services category.
extension ServicesCategoryTitle on ServicesCategory {
  String get title => switch (this) {
        ServicesCategory.all => S.current.servicesAll,
        ServicesCategory.repositories => S.current.repositories,
        ServicesCategory.humanResources => S.current.humanResources,
        ServicesCategory.salaries => S.current.salaries,
        ServicesCategory.registration => S.current.registration,
        ServicesCategory.study => S.current.study,
        ServicesCategory.leaves => S.current.leaves,
      };
}
