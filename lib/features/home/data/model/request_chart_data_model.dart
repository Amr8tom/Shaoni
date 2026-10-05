import '../../domain/entities/request_chart_data.dart';

class RequestStatusGroupModel extends RequestStatusGroup {
  const RequestStatusGroupModel({
    super.nameAr,
    super.nameEn,
    super.count,
  });

  factory RequestStatusGroupModel.fromJson(Map<String, dynamic> json) {
    return RequestStatusGroupModel(
      nameAr: (json['nameAr'] ?? '').toString(),
      nameEn: (json['nameEn'] ?? '').toString(),
      count: json['count'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'nameAr': nameAr,
        'nameEn': nameEn,
        'count': count,
      };
}

class RequestChartDataModel extends RequestChartData {
  const RequestChartDataModel({
    super.totalRequests,
    super.statusGroups,
  });

  factory RequestChartDataModel.fromJson(Map<String, dynamic> json) {
    final raw = json['statusGroups'];
    return RequestChartDataModel(
      totalRequests: json['totalRequests'] as int? ?? 0,
      statusGroups: raw is List
          ? raw
              .whereType<Map<String, dynamic>>()
              .map(RequestStatusGroupModel.fromJson)
              .toList()
          : const [],
    );
  }

  Map<String, dynamic> toJson() => {
        'totalRequests': totalRequests,
        'statusGroups': statusGroups
            .map((g) => RequestStatusGroupModel(
                  nameAr: g.nameAr,
                  nameEn: g.nameEn,
                  count: g.count,
                ).toJson())
            .toList(),
      };
}
