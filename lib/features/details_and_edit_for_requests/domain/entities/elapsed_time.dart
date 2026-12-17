import 'package:equatable/equatable.dart';

import '../../../../generated/l10n.dart';

/// Time since the request was created, calculated by the server
/// ("6d 6h 2m" / "6 يوم 6 ساعة 2 دقيقة").
class ElapsedTime extends Equatable {
  final int totalSeconds;
  final int days;
  final int hours;
  final int minutes;
  final String? textAr;
  final String? textEn;

  const ElapsedTime({
    this.totalSeconds = 0,
    this.days = 0,
    this.hours = 0,
    this.minutes = 0,
    this.textAr,
    this.textEn,
  });

  /// The server text in the current language ('' when missing)
  String get text {
    final isEn = S.current.localeee == 'en';
    return ((isEn ? textEn : textAr) ?? '').trim();
  }

  @override
  List<Object?> get props =>
      [totalSeconds, days, hours, minutes, textAr, textEn];
}
