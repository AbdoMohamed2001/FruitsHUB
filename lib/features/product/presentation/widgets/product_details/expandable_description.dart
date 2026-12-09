import 'package:flutter/material.dart';

import '../../../../../core/utils/app_theme.dart';
import '../../../../../core/utils/text_styles.dart';
import '../../../../../generated/l10n.dart';

/// Description limited to a few lines, with "Read more" / "Show less".
class ExpandableDescription extends StatefulWidget {
  const ExpandableDescription({super.key, required this.text});

  final String text;

  @override
  State<ExpandableDescription> createState() => _ExpandableDescriptionState();
}

class _ExpandableDescriptionState extends State<ExpandableDescription> {
  static const _collapsedLines = 4;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final style = TextStyles.textStyle13SemiBold.copyWith(
      color: colors.onSurfaceVariant,
      fontWeight: FontWeight.w500,
      height: 1.55,
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        // Only show the toggle when the text is actually cut off.
        final painter = TextPainter(
          text: TextSpan(text: widget.text, style: style),
          maxLines: _collapsedLines,
          textDirection: Directionality.of(context),
        )..layout(maxWidth: constraints.maxWidth);
        final overflows = painter.didExceedMaxLines;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.topCenter,
              child: Text(
                widget.text,
                style: style,
                maxLines: _expanded ? null : _collapsedLines,
                overflow:
                    _expanded ? TextOverflow.visible : TextOverflow.ellipsis,
              ),
            ),
            if (overflows)
              GestureDetector(
                onTap: () => setState(() => _expanded = !_expanded),
                child: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    _expanded ? S.of(context).readLess : S.of(context).readMore,
                    style: TextStyles.textStyle13Bold
                        .copyWith(color: colors.secondary),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
