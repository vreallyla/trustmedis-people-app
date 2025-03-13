import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class CardWithColorGradient extends StatelessWidget {
  const CardWithColorGradient({
    Key? key,
    this.width = double.infinity,
    this.height,
    this.paddingLevel = SpacingLevel.l2,
    this.roundLevel = SpacingLevel.l2,
    required this.child,
    required this.colorGradient,
  }) : super(key: key);

  final double? width;
  final double? height;
  final SpacingLevel? paddingLevel;
  final SpacingLevel? roundLevel;
  final List<Color> colorGradient;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final double padding = spacingList[paddingLevel!]!;
    final double round = spacingList[roundLevel!]!;

    return Container(
      padding: EdgeInsets.all(padding),
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: colorGradient,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(round),
        ),
      ),
      child: child,
    );
  }
}
