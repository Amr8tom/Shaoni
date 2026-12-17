import 'package:flutter/material.dart';

import '../../../../../core/constants/app_sizes.dart';
import '../../../../../core/constants/colors.dart';

/// Round avatar with the first letters of the requester's name (e.g. "OA").
class RequesterInitials extends StatelessWidget {
  const RequesterInitials({super.key, required this.name, this.initials});

  final String name;

  /// Ready-made letters from the API (e.g. "OA"); built from [name] if empty
  final String? initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: AppSizes.homeIconTileSize,
      height: AppSizes.homeIconTileSize,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: ColorRes.initialsBlue.withValues(alpha: 0.1),
        shape: BoxShape.circle,
      ),
      child: Text(
        _initials(),
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: ColorRes.initialsBlue,
              fontWeight: FontWeight.w600,
              fontSize: AppSizes.iconSm * 0.875,
            ),
      ),
    );
  }

  String _initials() {
    final given = initials?.trim() ?? '';
    if (given.isNotEmpty) return given.toUpperCase();
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    if (parts.isEmpty) return '';
    final first = parts.first[0];
    final last = parts.length > 1 ? parts.last[0] : '';
    return (first + last).toUpperCase();
  }
}
