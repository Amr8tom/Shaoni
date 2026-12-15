import 'package:equatable/equatable.dart';

/// A request from an employee that waits for (or already got) my decision.
class ApprovalRequest extends Equatable {
  final int id;
  final String employeeNameAr;
  final String employeeNameEn;
  final String departmentAr;
  final String departmentEn;

  /// Service tech code (e.g. `hr.leave`), used to pick the icon
  final String serviceCode;
  final String requestTypeAr;
  final String requestTypeEn;
  final String detailsAr;
  final String detailsEn;

  /// Optional warning shown at the bottom of the card (e.g. team conflict)
  final String? conflictNoteAr;
  final String? conflictNoteEn;

  /// How long the request has been waiting
  final Duration waitingFor;

  const ApprovalRequest({
    required this.id,
    required this.employeeNameAr,
    required this.employeeNameEn,
    required this.departmentAr,
    required this.departmentEn,
    required this.serviceCode,
    required this.requestTypeAr,
    required this.requestTypeEn,
    required this.detailsAr,
    required this.detailsEn,
    required this.waitingFor,
    this.conflictNoteAr,
    this.conflictNoteEn,
  });

  @override
  List<Object?> get props => [
        id,
        employeeNameAr,
        employeeNameEn,
        departmentAr,
        departmentEn,
        serviceCode,
        requestTypeAr,
        requestTypeEn,
        detailsAr,
        detailsEn,
        conflictNoteAr,
        conflictNoteEn,
        waitingFor,
      ];
}
