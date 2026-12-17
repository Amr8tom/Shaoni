import 'package:flutter/material.dart';

import '../../../../../common/widgets/sized_boxes/sizer.dart';
import '../../../domain/entities/needs_attention_item.dart';
import 'attention_item_card.dart';

/// The attention cards. Shows at most [maxVisible] cards; when there are
/// more, the list keeps that height and the rest scroll inside it.
class AttentionItemsList extends StatefulWidget {
  const AttentionItemsList({
    super.key,
    required this.items,
    this.actingRequestId,
    this.maxVisible = 3,
  });

  final List<NeedsAttentionItem> items;
  final int? actingRequestId;
  final int maxVisible;

  @override
  State<AttentionItemsList> createState() => _AttentionItemsListState();
}

class _AttentionItemsListState extends State<AttentionItemsList> {
  final _visibleKey = GlobalKey();
  final _scrollController = ScrollController();

  /// Height of the first [maxVisible] cards, measured after the first frame
  double? _visibleHeight;

  bool get _hasMore => widget.items.length > widget.maxVisible;

  @override
  void didUpdateWidget(covariant AttentionItemsList oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Back to a few items: measure again next time the list grows
    if (!_hasMore) _visibleHeight = null;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_hasMore) return _column(widget.items);

    // First frame: lay out only the visible cards and measure them
    if (_visibleHeight == null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
      return KeyedSubtree(
        key: _visibleKey,
        child: _column(widget.items.take(widget.maxVisible).toList()),
      );
    }

    // Then: same height, all cards, scrolling inside
    return SizedBox(
      height: _visibleHeight,
      child: Scrollbar(
        controller: _scrollController,
        child: ListView.separated(
          controller: _scrollController,
          primary: false,
          padding: EdgeInsets.zero,
          physics: const ClampingScrollPhysics(),
          itemCount: widget.items.length,
          separatorBuilder: (_, __) => const Sizer(height: 10),
          itemBuilder: (_, index) => _card(widget.items[index]),
        ),
      ),
    );
  }

  void _measure() {
    if (!mounted) return;
    final height = _visibleKey.currentContext?.size?.height;
    if (height != null && height > 0) setState(() => _visibleHeight = height);
  }

  Widget _column(List<NeedsAttentionItem> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < items.length; i++) ...[
          if (i > 0) const Sizer(height: 10),
          _card(items[i]),
        ],
      ],
    );
  }

  Widget _card(NeedsAttentionItem item) {
    return AttentionItemCard(
      item: item,
      isActing: item.requestId == widget.actingRequestId,
    );
  }
}
