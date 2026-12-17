import 'package:equatable/equatable.dart';

import 'needs_attention_item.dart';

/// GET /NeedsAttention: the items waiting on the current user.
class NeedsAttention extends Equatable {
  /// Number of items, shown in the section badge
  final int totalCount;

  /// Newest activity first
  final List<NeedsAttentionItem> items;

  const NeedsAttention({this.totalCount = 0, this.items = const []});

  @override
  List<Object?> get props => [totalCount, items];
}
