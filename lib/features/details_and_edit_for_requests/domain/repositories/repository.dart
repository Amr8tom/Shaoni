import 'package:dartz/dartz.dart';
import 'package:shaoni/features/details_and_edit_for_requests/domain/entities/request_with_stage.dart';

import '../../../../core/error/failure.dart';
import '../entities/status.dart';
import '../entities/approve_request.dart';
import '../entities/all_requests_with_stages.dart';
import '../entities/edit/edit_response.dart';
import '../use_cases/approve_request_use_case.dart';
import '../use_cases/get_all_kafeel_requests_use_case.dart';
import '../use_cases/get_all_manager_requests_use_case.dart';
import '../use_cases/get_all_user_requests_use_case.dart';
import '../use_cases/get_attendance_edit_use_case.dart';
import '../use_cases/get_car_permission_edit_use_case.dart';
import '../use_cases/get_exit_permission_edit_use_case.dart';
import '../use_cases/get_request_details_use_case.dart';
import '../use_cases/get_study_edit_use_case.dart';
import '../use_cases/get_start_work_edit_use_case.dart';
import '../use_cases/get_experience_certificate_edit_use_case.dart';
import '../use_cases/get_id_document_edit_use_case.dart';
import '../use_cases/get_medical_insurance_edit_use_case.dart';
import '../use_cases/get_training_request_edit_use_case.dart';
import '../use_cases/get_product_order_edit_use_case.dart';
import '../use_cases/get_outside_working_edit_use_case.dart';
import '../use_cases/get_salary_transfer_edit_use_case.dart';
import '../use_cases/get_loan_edit_use_case.dart';
import '../use_cases/get_scrap_request_edit_use_case.dart';
import '../use_cases/get_visa_request_edit_use_case.dart';
import '../use_cases/get_ticket_booking_edit_use_case.dart';
import '../use_cases/get_leave_interruption_edit_use_case.dart';
import '../use_cases/outside_working_line_action_use_case.dart';
import '../entities/outside_working_line_action_response.dart';
import '../use_cases/get_outside_working_requests_use_case.dart';
import '../use_cases/get_leave_replace_edit_use_case.dart';

abstract class MyRequestsRepository {
  /// get
  Future<Either<Failure, AllRequestsWithStages>> getAllUserRequests(
      {required GetAllUserRequestsParams params});
  Future<Either<Failure, AllRequestsWithStages>> getAllManagerRequests(
      {required GetAllManagerRequestsParams params});
  Future<Either<Failure, AllRequestsWithStages>> getAllKafeelRequests(
      {required GetAllKafeelRequestsParams params});
  Future<Either<Failure, RequestWithStage>> getRequestDetails(
      {required GetRequestDetailsParams params});
  Future<Either<Failure, List<Status>>> getStatusByServiceId(
      {required int serviceId});
  Future<Either<Failure, ApproveRequest>> acceptRequest(
      {required AcceptRequestParams params});

  /// ============================ edit ============================
  Future<Either<Failure, EditResponse>> getCarPermissionEdit({
    required GetCarPermissionEditParams params,
  });

  Future<Either<Failure, EditResponse>> getExitPermissionEdit({
    required GetExitPermissionEditParams params,
  });

  Future<Either<Failure, EditResponse>> getAttendanceEdit({
    required GetAttendanceEditParams params,
  });

  Future<Either<Failure, EditResponse>> getStudyEdit({
    required GetStudyEditParams params,
  });

  Future<Either<Failure, EditResponse>> getStartWorkEdit({
    required GetStartWorkEditParams params,
  });

  Future<Either<Failure, EditResponse>> getExperienceCertificateEdit({
    required GetExperienceCertificateEditParams params,
  });

  Future<Either<Failure, EditResponse>> getIDDocumentEdit({
    required GetIDDocumentEditParams params,
  });

  Future<Either<Failure, EditResponse>> getMedicalInsuranceEdit({
    required GetMedicalInsuranceEditParams params,
  });

  Future<Either<Failure, EditResponse>> getTrainingRequestEdit({
    required GetTrainingRequestEditParams params,
  });

  Future<Either<Failure, EditResponse>> getProductOrderEdit({
    required GetProductOrderEditParams params,
  });

  Future<Either<Failure, EditResponse>> getOutsideWorkingEdit({
    required GetOutsideWorkingEditParams params,
  });

  Future<Either<Failure, EditResponse>> getSalaryTransferEdit({
    required GetSalaryTransferEditParams params,
  });

  Future<Either<Failure, EditResponse>> getLoanEdit({
    required GetLoanEditParams params,
  });

  Future<Either<Failure, EditResponse>> getScrapRequestEdit({
    required GetScrapRequestEditParams params,
  });

  Future<Either<Failure, EditResponse>> getVisaRequestEdit({
    required GetVisaRequestEditParams params,
  });

  Future<Either<Failure, EditResponse>> getTicketBookingEdit({
    required GetTicketBookingEditParams params,
  });

  Future<Either<Failure, EditResponse>> getLeaveInterruptionEdit({
    required GetLeaveInterruptionEditParams params,
  });

  Future<Either<Failure, EditResponse>> getLeaveReplaceEdit({
    required GetLeaveReplaceEditParams params,
  });

  /// Employee accept / refuse on a single outside-working assignment line.
  Future<Either<Failure, OutsideWorkingLineActionResponse>>
      outsideWorkingLineAction({
    required OutsideWorkingLineActionParams params,
  });

  /// Paged outside-working requests for the current user's grid.
  Future<Either<Failure, AllRequestsWithStages>> getOutsideWorkingRequests({
    required GetOutsideWorkingRequestsParams params,
  });
}
