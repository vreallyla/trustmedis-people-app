import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class MSpacing extends StatelessWidget {
  const MSpacing({
    super.key,
    this.symmetric,
    this.level = SpacingLevel.l1,
    required this.child,
  });

  final MSpacingType? symmetric;
  final SpacingLevel level;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: symmetric == null
          ? EdgeInsets.all(spacingList[level]!)
          : symmetric == MSpacingType.horizontal
              ? EdgeInsets.symmetric(horizontal: spacingList[level]!)
              : EdgeInsets.symmetric(vertical: spacingList[level]!),
      child: child,
    );
  }
}
