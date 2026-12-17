import '../../../generated/l10n.dart';
import '../../constants/service_codes.dart';

/// Readable English name of each service code.
/// (The API sends the code, e.g. "hr.leave", as the English name.)
extension ServiceCodeLabel on ServiceCode {
  String get label => switch (this) {
        ServiceCode.exitPermission => S.current.exitPermissionRequest,
        ServiceCode.loan => S.current.loanRequest,
        ServiceCode.outsideWorking => S.current.outsideWorkingRequest,
        ServiceCode.attendanceUpdate => S.current.attendance,
        ServiceCode.visaRequest => S.current.visaRequest,
        ServiceCode.productRequest => S.current.productOrder,
        ServiceCode.carPermission => S.current.carPermitRequest,
        ServiceCode.studyRequest => S.current.study,
        ServiceCode.scrapRequest => S.current.scrapRequest,
        ServiceCode.startWork => S.current.startWork,
        ServiceCode.salaryTransfer => S.current.salaryTransferRequest,
        ServiceCode.employeeTicketBooking => S.current.ticketBooking,
        ServiceCode.idRenewalRequest => S.current.idRenewalDocument,
        ServiceCode.complaintRequest => S.current.complaintRequest,
        ServiceCode.trainingRequest => S.current.trainingRequest,
        ServiceCode.medicalInsuranceUpgrade => S.current.medicalInsurance,
        ServiceCode.experienceCertificate => S.current.experienceCertificate,
        ServiceCode.leaveReplace => S.current.leaveReplaceRequest,
        ServiceCode.leave => S.current.leaveRequestTitle,
        ServiceCode.leaveInterruptionRequest =>
          S.current.leaveInterruptionRequest,
      };
}

/// Service name to show in the current language.
/// Arabic: the API's Arabic name. English: the readable name when the API
/// sent a code, otherwise the API's English name.
String serviceDisplayName({String? nameAr, String? nameEn, String? code}) {
  final known = ServiceCode.fromCode(nameEn) ?? ServiceCode.fromCode(code);

  if (S.current.localeee == 'ar') {
    if (nameAr != null && nameAr.isNotEmpty) return nameAr;
    return known?.label ?? nameEn ?? '';
  }

  return known?.label ??
      ((nameEn != null && nameEn.isNotEmpty) ? nameEn : nameAr ?? '');
}
