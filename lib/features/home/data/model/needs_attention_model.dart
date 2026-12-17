import '../../domain/entities/needs_attention.dart';
import 'needs_attention_item_model.dart';

class NeedsAttentionModel extends NeedsAttention {
  const NeedsAttentionModel({super.totalCount, super.items});

  factory NeedsAttentionModel.fromJson(Map<String, dynamic> json) {
    final rawItems = json['items'];
    final items = rawItems is List
        ? rawItems
            .whereType<Map<String, dynamic>>()
            .map(NeedsAttentionItemModel.fromJson)
            // Without a request id we can't act on it or open it
            .where((item) => item.requestId != 0)
            .toList()
        : <NeedsAttentionItemModel>[];

    return NeedsAttentionModel(
      totalCount: (json['totalCount'] as num?)?.toInt() ?? items.length,
      items: items,
    );
  }
}
