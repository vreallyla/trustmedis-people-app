import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class CardCanvas extends StatelessWidget {
  const CardCanvas({
    super.key,
    this.bg = Colors.white,
    this.isTransparent = false,
    this.withoutPadding = false,
    required this.child,
    this.height,
    this.radius = 20,
  });

  final Color bg;
  final double? height;
  final double radius;
  final bool isTransparent;
  final bool withoutPadding;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    Widget getChild =
        withoutPadding ? child : MSpacing(level: SpacingLevel.l2, child: child);

    if (height != null) {
      return Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(radius)),
            color: isTransparent
                ? bg.withAlpha(
                    (0.3 * 255).toInt(),
                  )
                : bg),
        child: getChild,
      );
    }
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
        color: isTransparent
            ? bg.withAlpha(
                (0.3 * 255).toInt(),
              )
            : bg,
      ),
      child: getChild,
    );
  }
}
