import 'package:get_it/get_it.dart';

import '../../features/notifications/data/data_sources/notification_local_data_source.dart';
import '../../features/notifications/data/data_sources/notification_remote_data_source.dart';
import '../../features/notifications/data/repositories/notification_repository_impl.dart';
import '../../features/notifications/domain/repositories/notification_repository.dart';
import '../../features/notifications/domain/use_cases/get_notifications_use_case.dart';
import '../../features/notifications/presentation/controller/notification_cubit.dart';

class NotificationServiceLocator {
  static Future execute({required GetIt serviceLocator}) async {
    /// Data sources
    serviceLocator.registerLazySingleton<NotificationRemoteDataSource>(
      () => NotificationRemoteDataSourceImp(serviceLocator()),
    );
    serviceLocator.registerLazySingleton<NotificationLocalDataSource>(
      () => NotificationLocalDataSourceImp(serviceLocator()),
    );

    /// Repository
    serviceLocator.registerLazySingleton<NotificationRepository>(
      () => NotificationRepositoryImp(
        serviceLocator(),
        serviceLocator(),
        serviceLocator(),
      ),
    );

    /// Use case
    serviceLocator.registerLazySingleton<GetNotificationsUseCase>(
      () => GetNotificationsUseCase(serviceLocator()),
    );

    /// Controller
    serviceLocator.registerFactory<NotificationCubit>(
      () => NotificationCubit(serviceLocator()),
    );
  }
}
