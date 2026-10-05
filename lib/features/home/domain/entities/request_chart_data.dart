import 'package:equatable/equatable.dart';

/// A single status bucket returned by the request chart-data endpoint.
class RequestStatusGroup extends Equatable {
  final String nameAr;
  final String nameEn;
  final int count;

  const RequestStatusGroup({
    this.nameAr = '',
    this.nameEn = '',
    this.count = 0,
  });

  @override
  List<Object?> get props => [nameAr, nameEn, count];
}

/// Aggregated request statistics for the home dashboard.
///
/// The endpoint returns many granular statuses with no category field, so the
/// three dashboard buckets are derived here by status name (matching the web
/// dashboard): the final-approval statuses ("Confirmed") count as approved,
/// "Rejected" as rejected, and everything else as still processing. Extend the
/// name sets below if new approved/rejected status names are introduced.
class RequestChartData extends Equatable {
  final int totalRequests;
  final List<RequestStatusGroup> statusGroups;

  const RequestChartData({
    this.totalRequests = 0,
    this.statusGroups = const [],
  });

  /// English status names that count as "approved" (معتمد).
  static const Set<String> _approvedNames = {'Confirmed'};

  /// English status names that count as "rejected" (مرفوض).
  static const Set<String> _rejectedNames = {'Rejected'};

  int _sumWhere(Set<String> names) => statusGroups
      .where((g) => names.contains(g.nameEn.trim()))
      .fold(0, (sum, g) => sum + g.count);

  int get approvedCount => _sumWhere(_approvedNames);

  int get rejectedCount => _sumWhere(_rejectedNames);

  /// Everything that is neither approved nor rejected is still processing.
  int get processingCount {
    final remainder = totalRequests - approvedCount - rejectedCount;
    return remainder < 0 ? 0 : remainder;
  }

  @override
  List<Object?> get props => [totalRequests, statusGroups];
}
