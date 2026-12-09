import 'package:flutter/material.dart';

/// Small product photo on a white rounded tile (placeholder when missing).
class OrderItemImage extends StatelessWidget {
  const OrderItemImage({super.key, required this.imageUrl, this.size = 48});

  final String? imageUrl;
  final double size;

  @override
  Widget build(BuildContext context) {
    const placeholder =
        Icon(Icons.checkroom_rounded, color: Colors.grey, size: 22);
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xffECEEED)),
      ),
      child: imageUrl == null
          ? placeholder
          : Image.network(
              imageUrl!,
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => placeholder,
            ),
    );
  }
}
