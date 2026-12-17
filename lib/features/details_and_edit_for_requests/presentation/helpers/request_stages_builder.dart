import 'package:intl/intl.dart';

import '../../../../generated/l10n.dart';
import '../../domain/entities/current_status.dart';
import '../../domain/entities/history.dart';
import '../../domain/entities/status.dart';
import '../../domain/enums_and_extentions/request_enums.dart';

enum StageStepState { done, current, upcoming, rejected }

/// One row of the approval path
class StageStep {
  final String title;
  final String? subtitle;
  final StageStepState state;

  const StageStep({required this.title, required this.state, this.subtitle});
}

/// Builds the approval path from the existing API data:
/// the service workflow (stage list), the server status names and the
/// request histories (who moved the request to a stage and when).
class RequestStagesBuilder {
  final CurrentStatus status;
  final String serviceCode;
  final List<Status> serviceStatuses;
  final List<History> histories;

  RequestStagesBuilder({
    required this.status,
    required this.serviceCode,
    List<Status>? serviceStatuses,
    List<History>? histories,
  })  : serviceStatuses = serviceStatuses ?? const [],
        histories = histories ?? const [];

  /// End states are not steps on the path; they stop it
  static const Set<RequestStatusEnum> _endStates = {
    RequestStatusEnum.rejected,
    RequestStatusEnum.cancel,
    RequestStatusEnum.notValid,
  };

  bool get _isAr => S.current.localeee != 'en';

  RequestStatusEnum get currentEnum => status.techName.toRequestStatusEnum;

  /// Rejected / cancelled / not valid
  bool get isStopped => _endStates.contains(currentEnum);

  /// Stages of this service without the end states
  List<RequestStatusEnum> get path => status
      .getRequestStatusEnumList(serviceType: serviceCode)
      .where((stage) => !_endStates.contains(stage))
      .toList();

  Map<RequestStatusEnum, Status> get _serverByEnum {
    final map = <RequestStatusEnum, Status>{};
    for (final s in serviceStatuses) {
      final key = s.techName.toRequestStatusEnum;
      if (key != RequestStatusEnum.none) map[key] = s;
    }
    return map;
  }

  /// Latest history entry for each stage. The history status may come
  /// empty, so it falls back to matching the statusId with the server list.
  Map<RequestStatusEnum, History> get _historyByEnum {
    final byId = {
      for (final s in serviceStatuses) s.id: s.techName.toRequestStatusEnum
    };
    final map = <RequestStatusEnum, History>{};
    for (final h in histories) {
      final fromStatus = h.status.techName.toRequestStatusEnum;
      final stage = fromStatus != RequestStatusEnum.none
          ? fromStatus
          : (byId[h.statusId] ?? RequestStatusEnum.none);
      if (stage == RequestStatusEnum.none) continue;
      final old = map[stage];
      if (old == null || h.changedAt.isAfter(old.changedAt)) map[stage] = h;
    }
    return map;
  }

  /// Server name of the stage (same names as the website), else the app label
  String _title(RequestStatusEnum stage, Map<RequestStatusEnum, Status> m) {
    final s = m[stage];
    final name = _isAr ? (s?.nameAr ?? s?.nameEn) : (s?.nameEn ?? s?.nameAr);
    if (name != null && name.trim().isNotEmpty) return name;
    return stage.label;
  }

  /// "Omar Khaled · 9:42 AM · Nov 5, 2026"
  String? _subtitle(History? h) {
    if (h == null) return null;
    final locale = _isAr ? 'ar' : 'en';
    final time = DateFormat('h:mm a', locale).format(h.changedAt);
    final date = DateFormat(_isAr ? 'd MMMM yyyy' : 'MMM d, yyyy', locale).format(h.changedAt);
    final by = h.changedBy.trim();
    return [if (by.isNotEmpty) by, time, date].join(' · ');
  }

  List<StageStep> build() {
    final stages = path;
    final names = _serverByEnum;
    final history = _historyByEnum;

    if (isStopped) {
      // Steps reached before the stop, then the red stop step
      final lastReached = stages.lastIndexWhere(history.containsKey);
      return [
        for (var i = 0; i <= lastReached; i++)
          StageStep(
            title: _title(stages[i], names),
            subtitle: _subtitle(history[stages[i]]),
            state: StageStepState.done,
          ),
        StageStep(
          title: _isAr
              ? (status.nameAr ?? status.nameEn ?? S.current.stageRejected)
              : (status.nameEn ?? status.nameAr ?? S.current.stageRejected),
          subtitle: _subtitle(history[currentEnum]),
          state: StageStepState.rejected,
        ),
      ];
    }

    final active = stages.indexOf(currentEnum);
    final isFinished = active == stages.length - 1;

    return [
      for (var i = 0; i < stages.length; i++)
        StageStep(
          title: _title(stages[i], names),
          subtitle: _subtitle(history[stages[i]]),
          state:
              _stateFor(i, active, isFinished, history.containsKey(stages[i])),
        ),
    ];
  }

  StageStepState _stateFor(int i, int active, bool isFinished, bool reached) {
    // Unknown current stage: trust the histories only
    if (active == -1) {
      return reached ? StageStepState.done : StageStepState.upcoming;
    }
    if (i < active || (isFinished && i == active)) return StageStepState.done;
    if (i == active) return StageStepState.current;
    return StageStepState.upcoming;
  }
}
