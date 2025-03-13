import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class MSpacingSide extends StatelessWidget {
  const MSpacingSide({
    super.key,
    this.topLevel,
    this.rightLevel,
    this.bottomLevel,
    this.leftLevel,
    required this.child,
  });

  final SpacingLevel? topLevel;
  final SpacingLevel? rightLevel;
  final SpacingLevel? bottomLevel;
  final SpacingLevel? leftLevel;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        top: topLevel != null ? spacingList[topLevel]! : 0.toDouble(),
        right: rightLevel != null ? spacingList[rightLevel]! : 0.toDouble(),
        bottom: bottomLevel != null ? spacingList[bottomLevel]! : 0.toDouble(),
        left: leftLevel != null ? spacingList[leftLevel]! : 0.toDouble(),
      ),
      child: child,
    );
  }
}
