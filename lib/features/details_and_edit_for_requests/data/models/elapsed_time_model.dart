import '../../domain/entities/elapsed_time.dart';

class ElapsedTimeModel extends ElapsedTime {
  const ElapsedTimeModel({
    super.totalSeconds,
    super.days,
    super.hours,
    super.minutes,
    super.textAr,
    super.textEn,
  });

  /// Returns null when [json] is not an object
  static ElapsedTimeModel? fromJsonOrNull(dynamic json) {
    if (json is! Map<String, dynamic>) return null;
    return ElapsedTimeModel(
      totalSeconds: (json['totalSeconds'] as num?)?.toInt() ?? 0,
      days: (json['days'] as num?)?.toInt() ?? 0,
      hours: (json['hours'] as num?)?.toInt() ?? 0,
      minutes: (json['minutes'] as num?)?.toInt() ?? 0,
      textAr: json['textAr'] as String?,
      textEn: json['textEn'] as String?,
    );
  }

  static Map<String, dynamic> toJsonFromEntity(ElapsedTime entity) {
    return {
      'totalSeconds': entity.totalSeconds,
      'days': entity.days,
      'hours': entity.hours,
      'minutes': entity.minutes,
      'textAr': entity.textAr,
      'textEn': entity.textEn,
    };
  }
}
