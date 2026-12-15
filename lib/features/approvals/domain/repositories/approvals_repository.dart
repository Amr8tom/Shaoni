import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../entities/approval_request.dart';

abstract class ApprovalsRepository {
  /// Requests waiting for my decision
  Future<Either<Failure, List<ApprovalRequest>>> getPendingApprovals();

  /// Requests I already decided on
  Future<Either<Failure, List<ApprovalRequest>>> getDecidedApprovals();
}
