import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class MSpacingGap extends StatelessWidget {
  const MSpacingGap({
    super.key,
    this.symmetric = MSpacingType.vertical,
    this.level = SpacingLevel.l1,
  });

  final MSpacingType symmetric;
  final SpacingLevel level;

  @override
  Widget build(BuildContext context) {
    return symmetric == MSpacingType.vertical
        ? SizedBox(
            height: spacingList[level],
          )
        : SizedBox(
            width: spacingList[level],
          );
  }
}
