import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../core/utils/app_theme.dart';
import 'carousel_page_indicator.dart';

/// Product photos in a rounded card. Slides to the next photo automatically
/// every [interval]; swiping by hand restarts the timer.
class ProductImageCarousel extends StatefulWidget {
  const ProductImageCarousel({
    super.key,
    required this.images,
    this.interval = const Duration(seconds: 3),
    this.topEnd,
  });

  final List<String> images;

  /// Optional widget pinned to the top-end corner (e.g. a favourite button).
  final Widget? topEnd;
  final Duration interval;

  @override
  State<ProductImageCarousel> createState() => _ProductImageCarouselState();
}

class _ProductImageCarouselState extends State<ProductImageCarousel> {
  final _controller = PageController();
  Timer? _timer;
  int _current = 0;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    if (widget.images.length < 2) return;
    _timer = Timer.periodic(widget.interval, (_) {
      if (!mounted || !_controller.hasClients) return;
      final next = (_current + 1) % widget.images.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: colors.outlineVariant, width: 3),
          boxShadow: [
            if (!context.isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Restart the timer when the user swipes.
            NotificationListener<ScrollStartNotification>(
              onNotification: (notification) {
                if (notification.dragDetails != null) _startTimer();
                return false;
              },
              child: PageView.builder(
                controller: _controller,
                itemCount: widget.images.isEmpty ? 1 : widget.images.length,
                onPageChanged: (index) => setState(() => _current = index),
                itemBuilder: (_, index) {
                  if (widget.images.isEmpty) {
                    return const Icon(Icons.image_outlined,
                        size: 48, color: Colors.grey);
                  }
                  return Padding(
                    padding: const EdgeInsets.all(16),
                    child: Image.network(
                      widget.images[index],
                      fit: BoxFit.contain,
                      loadingBuilder: (_, child, progress) => progress == null
                          ? child
                          : const Center(
                              child: CircularProgressIndicator(strokeWidth: 2),
                            ),
                      errorBuilder: (_, __, ___) => const Icon(
                        Icons.image_not_supported_outlined,
                        size: 48,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
              ),
            ),
            if (widget.topEnd != null)
              PositionedDirectional(
                top: 12,
                end: 12,
                child: widget.topEnd!,
              ),
            // Page dots (or a counter when there are many photos)
            if (widget.images.length > 1)
              Positioned(
                left: 0,
                right: 0,
                bottom: 12,
                child: Center(
                  child: CarouselPageIndicator(
                    count: widget.images.length,
                    current: _current,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
