import 'package:intl/intl.dart';

import '../../../../generated/l10n.dart';
import '../../domain/entities/request_with_stage.dart';
import 'request_status_group.dart';

/// Texts shown under the service name in a request row.
class RequestRowInfo {
  const RequestRowInfo._();

  /// "Nov 5, 2026" (falls back to the raw yyyy-MM-dd)
  static String date(RequestWithStage item) {
    final raw = item.request?.createdAt ?? '';
    final parsed = DateTime.tryParse(raw);
    if (parsed == null) return raw.length >= 10 ? raw.substring(0, 10) : raw;
    try {
      return DateFormat.yMMMd(S.current.localeee).format(parsed.toLocal());
    } catch (_) {
      return raw.substring(0, 10);
    }
  }

  /// "Nov 5, 2026 · 6d 6h 2m" for active requests (time since it was
  /// created, from the server `elapsedTime`), only the date otherwise.
  static String dateWithElapsed(RequestWithStage item) {
    final elapsed = item.elapsedTime?.text ?? '';
    final isActive =
        RequestStatusGroup.of(item.currentStatus) == RequestStatusGroup.active;
    if (!isActive || elapsed.isEmpty) return date(item);
    return '${date(item)} · $elapsed';
  }

  /// "With Omar for 1d 4h · Nov 5, 2026" for active requests,
  /// only the date otherwise.
  static String details(RequestWithStage item) {
    final approver = item.managerFullName?.trim() ?? '';
    final isActive =
        RequestStatusGroup.of(item.currentStatus) == RequestStatusGroup.active;

    if (!isActive || approver.isEmpty) return date(item);

    final withFor = S.current.ordersWithFor(approver, _waitingTime(item));
    return '$withFor · ${date(item)}';
  }

  /// Time since the last status change (or since it was created)
  static String _waitingTime(RequestWithStage item) {
    final histories = item.histories ?? item.request?.histories ?? const [];
    DateTime? since = histories.isEmpty
        ? null
        : histories
            .map((h) => h.changedAt)
            .reduce((a, b) => a.isAfter(b) ? a : b);
    since ??= DateTime.tryParse(item.request?.createdAt ?? '');
    if (since == null) return '';

    final waited = DateTime.now().difference(since.toLocal());
    final days = waited.inDays;
    final hours = waited.inHours.remainder(24).clamp(days > 0 ? 0 : 1, 23);

    return days > 0
        ? S.current.durationDaysHours(days, hours)
        : S.current.durationHours(hours);
  }
}
