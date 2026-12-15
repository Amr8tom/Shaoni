import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../details_and_edit_for_requests/domain/entities/current_status.dart';

/// Picks the badge color for a request status, matching the new design:
/// accepted = green, rejected = red, returned / pending = orange,
/// everything else = blue (in progress).
class RequestStatusStyle {
  const RequestStatusStyle._();

  /// True when the request was sent back to the employee to edit it.
  static bool isReturned(CurrentStatus? status) =>
      '${status?.techName ?? ''} ${status?.nameEn ?? ''}'
          .toLowerCase()
          .contains('return');

  static Color colorFor(CurrentStatus? status) {
    final name =
        '${status?.techName ?? ''} ${status?.nameEn ?? ''}'.toLowerCase();

    if (name.contains('reject') || name.contains('cancel')) {
      return ColorRes.rejectedRed;
    }
    if (name.contains('confirm') ||
        name.contains('approv') ||
        name.contains('accept') ||
        name.contains('done')) {
      return ColorRes.primary;
    }
    if (name.contains('return') ||
        name.contains('new') ||
        name.contains('pending') ||
        name.contains('draft')) {
      return ColorRes.pendingOrange;
    }
    return ColorRes.initialsBlue;
  }
}
