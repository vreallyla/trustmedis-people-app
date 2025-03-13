import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class InputCanvas extends StatelessWidget {
  const InputCanvas({
    super.key,
    required this.isSmall,
    required this.child,
    this.isTextArea = false,
    this.height,
  });

  final bool isSmall;
  final bool isTextArea;
  final Widget child;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // GAP
        const MSpacingGap(
          level: SpacingLevel.l0,
        ),

        Skeleton.replace(
          width: double.infinity,
          height: height ?? ((isSmall ? 36 : 45) * (isTextArea ? 2 : 1)),
          child: SizedBox(
              height: isSmall ? 36 : 45, width: double.infinity, child: child),
        ),

        // GAP
        const MSpacingGap(
          level: SpacingLevel.l0,
        ),
      ],
    );
  }
}
