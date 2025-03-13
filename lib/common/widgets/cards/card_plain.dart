import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class CardPlain extends StatelessWidget {
  const CardPlain({
    Key? key,
    this.withShadow = false,
    this.width = double.infinity,
    this.borderColor,
    this.bgColor = Colors.white,
    this.paddingLevel = SpacingLevel.l2,
    this.roundLevel = SpacingLevel.l2,
    this.paddingSymmetric,
    required this.child,
  }) : super(key: key);

  final bool? withShadow;
  final double? width;
  final Color? borderColor;
  final Color? bgColor;
  final SpacingLevel? paddingLevel;
  final SpacingLevel? roundLevel;
  final MSpacingType? paddingSymmetric;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double padding = spacingList[paddingLevel!]!;
    final double round = spacingList[roundLevel!]!;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: paddingSymmetric == null ||
                paddingSymmetric == MSpacingType.horizontal
            ? padding
            : 0,
        vertical: paddingSymmetric == null ||
                paddingSymmetric == MSpacingType.vertical
            ? padding
            : 0,
      ),
      width: width,
      decoration: BoxDecoration(
        border: Border.all(
          color: borderColor ?? Colors.transparent,
          width: borderColor == null ? 0 : 1,
        ),
        color: bgColor,
        borderRadius: BorderRadius.all(
          Radius.circular(round),
        ),
        boxShadow: withShadow == true
            ? [
                const BoxShadow(
                  color: Colors.black26,
                  blurRadius: 15.0,
                  spreadRadius: -5.0,
                  offset: Offset(0, 5),
                ),
              ]
            : null,
      ),
      child: child,
    );
  }
}
