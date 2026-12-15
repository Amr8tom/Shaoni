import 'package:dartz/dartz.dart';

import '../../../../core/error/failure.dart';
import '../../domain/entities/approval_request.dart';
import '../../domain/repositories/approvals_repository.dart';

/// Temporary repository until the approvals API is ready.
/// Returns the same requests shown in the Figma design.
/// When the API is ready: add the real repository and switch it in
/// `ApprovalsServiceLocator`. Nothing else needs to change.
class ApprovalsDummyRepository implements ApprovalsRepository {
  const ApprovalsDummyRepository();

  static const String _conflictAr = 'يتعارض مع موظف واحد في الفريق';
  static const String _conflictEn = 'Conflicts with one team member';

  @override
  Future<Either<Failure, List<ApprovalRequest>>> getPendingApprovals() async {
    return const Right([
      ApprovalRequest(
        id: 1,
        employeeNameAr: 'هدى صالح',
        employeeNameEn: 'Huda Saleh',
        departmentAr: 'العمليات - جدة',
        departmentEn: 'Operations - Jeddah',
        serviceCode: 'hr.leave',
        requestTypeAr: 'إجازة سنوية',
        requestTypeEn: 'Annual leave',
        detailsAr: '17-19 نوفمبر . 3 ايام',
        detailsEn: 'Nov 17-19 . 3 days',
        waitingFor: Duration(hours: 4),
        conflictNoteAr: _conflictAr,
        conflictNoteEn: _conflictEn,
      ),
      ApprovalRequest(
        id: 2,
        employeeNameAr: 'خالد عمر',
        employeeNameEn: 'Khaled Omar',
        departmentAr: 'العمليات - جدة',
        departmentEn: 'Operations - Jeddah',
        serviceCode: 'overtime',
        requestTypeAr: 'تكليف عمل اضافي',
        requestTypeEn: 'Overtime assignment',
        detailsAr: '3 موظفين . 6 ساعات',
        detailsEn: '3 employees . 6 hours',
        waitingFor: Duration(days: 1),
        conflictNoteAr: _conflictAr,
        conflictNoteEn: _conflictEn,
      ),
      ApprovalRequest(
        id: 3,
        employeeNameAr: 'ليلى أحمد',
        employeeNameEn: 'Layla Ahmed',
        departmentAr: 'العمليات - جدة',
        departmentEn: 'Operations - Jeddah',
        serviceCode: 'hr.exit.permission',
        requestTypeAr: 'إذن خروج',
        requestTypeEn: 'Exit permission',
        detailsAr: 'عمر الحربي . منذ يوم و4 ساعات . 5 نوفمبر 2026',
        detailsEn: 'Omar Al-Harbi . 1d 4h . Nov 5, 2026',
        waitingFor: Duration(hours: 2),
        conflictNoteAr: _conflictAr,
        conflictNoteEn: _conflictEn,
      ),
    ]);
  }

  /// Empty like the "decided" tab in the design
  @override
  Future<Either<Failure, List<ApprovalRequest>>> getDecidedApprovals() async {
    return const Right([]);
  }
}
