import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/usecases/base_usecase.dart';
import '../entities/approval_request.dart';
import '../repositories/approvals_repository.dart';

class GetPendingApprovalsUseCase
    extends UseCase<List<ApprovalRequest>, NoParams> {
  final ApprovalsRepository _repository;

  GetPendingApprovalsUseCase(this._repository);

  @override
  Future<Either<Failure, List<ApprovalRequest>>> call({
    required NoParams params,
  }) async {
    return await _repository.getPendingApprovals();
  }
}
