import '../../domain/entities/current_status.dart';

/// Groups used by the my requests status tabs.
/// The API has no such field, so we group by the status name:
/// accepted / rejected / cancelled = completed, draft = drafts, else active.
enum RequestStatusGroup {
  active,
  completed,
  drafts;

  static RequestStatusGroup of(CurrentStatus? status) {
    final name =
        '${status?.techName ?? ''} ${status?.nameEn ?? ''}'.toLowerCase();

    if (name.contains('draft')) return RequestStatusGroup.drafts;
    if (name.contains('reject') ||
        name.contains('refuse') ||
        name.contains('cancel') ||
        name.contains('confirm') ||
        name.contains('approv') ||
        name.contains('accept') ||
        name.contains('done')) {
      return RequestStatusGroup.completed;
    }
    return RequestStatusGroup.active;
  }
}
