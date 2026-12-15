import 'package:get_it/get_it.dart';

import '../../features/approvals/data/repositories/approvals_dummy_repository.dart';
import '../../features/approvals/domain/repositories/approvals_repository.dart';
import '../../features/approvals/domain/use_cases/get_decided_approvals_use_case.dart';
import '../../features/approvals/domain/use_cases/get_pending_approvals_use_case.dart';
import '../../features/approvals/presentation/controller/approvals_cubit.dart';

class ApprovalsServiceLocator {
  static Future<void> execute({required GetIt serviceLocator}) async {
    /// repositories (dummy until the approvals API is ready)
    serviceLocator.registerLazySingleton<ApprovalsRepository>(
      () => const ApprovalsDummyRepository(),
    );

    /// use cases
    serviceLocator.registerLazySingleton<GetPendingApprovalsUseCase>(
      () => GetPendingApprovalsUseCase(serviceLocator()),
    );
    serviceLocator.registerLazySingleton<GetDecidedApprovalsUseCase>(
      () => GetDecidedApprovalsUseCase(serviceLocator()),
    );

    /// controller
    serviceLocator.registerFactory<ApprovalsCubit>(
      () => ApprovalsCubit(serviceLocator(), serviceLocator()),
    );
  }
}
