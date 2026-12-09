import 'package:flutter/material.dart';

import '../app_theme.dart';

/// Round "back to top" button that fades/scales in once [controller] has
/// scrolled past [showAfter] pixels, and smoothly scrolls to the top on tap.
class ScrollToTopButton extends StatefulWidget {
  const ScrollToTopButton({
    super.key,
    required this.controller,
    this.showAfter = 800,
  });

  final ScrollController controller;
  final double showAfter;

  @override
  State<ScrollToTopButton> createState() => _ScrollToTopButtonState();
}

class _ScrollToTopButtonState extends State<ScrollToTopButton> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onScroll);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final visible = widget.controller.hasClients &&
        widget.controller.offset > widget.showAfter;
    // Rebuild only when visibility actually changes.
    if (visible != _visible) setState(() => _visible = visible);
  }

  void _scrollToTop() {
    final controller = widget.controller;
    // Long distances: jump close first so the animation stays short.
    if (controller.offset > 3000) controller.jumpTo(1500);
    controller.animateTo(
      0,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return IgnorePointer(
      ignoring: !_visible,
      child: AnimatedScale(
        scale: _visible ? 1 : 0.6,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        child: AnimatedOpacity(
          opacity: _visible ? 1 : 0,
          duration: const Duration(milliseconds: 200),
          child: Material(
            color: colors.primary,
            shape: const CircleBorder(),
            elevation: 4,
            shadowColor: Colors.black38,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: _scrollToTop,
              child: SizedBox(
                width: 48,
                height: 48,
                child: Icon(Icons.keyboard_arrow_up_rounded,
                    size: 28, color: colors.onPrimary),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
