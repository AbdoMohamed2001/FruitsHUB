import 'package:flutter/material.dart';

import '../../../../../../core/utils/app_theme.dart';
import '../../../../../orders/domain/entities/order_entity.dart';
import 'order_card_header.dart';
import 'order_card_summary.dart';
import 'order_details_section.dart';
import 'order_items_preview.dart';

/// One order: header, product thumbnails, summary, and expandable details.
class OrderCard extends StatefulWidget {
  const OrderCard({super.key, required this.order});

  final OrderEntity order;

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.outlineVariant, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OrderCardHeader(order: widget.order),
          const SizedBox(height: 14),
          OrderItemsPreview(items: widget.order.items),
          const SizedBox(height: 14),
          OrderCardSummary(
            order: widget.order,
            expanded: _expanded,
            onToggle: () => setState(() => _expanded = !_expanded),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            alignment: Alignment.topCenter,
            child: _expanded
                ? OrderDetailsSection(order: widget.order)
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}
