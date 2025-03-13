import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class InputSpace extends StatelessWidget {
  const InputSpace({super.key, required this.withoutEnterSpace});

  final bool withoutEnterSpace;

  @override
  Widget build(BuildContext context) {
    return MSpacingGap(
      level: withoutEnterSpace ? SpacingLevel.zero : SpacingLevel.l2,
    );
  }
}
