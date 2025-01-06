import 'package:flutter/material.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

class TApprocalCommonDelimiter extends StatelessWidget {
  const TApprocalCommonDelimiter({super.key});

  @override
  Widget build(BuildContext context) {
    return MSpacing(
      level: SpacingLevel.l1,
      symmetric: MSpacingType.horizontal,
      child: Container(
        width: 24,
        height: 1,
        color: MColors.grey.l3,
        child: const SizedBox(),
      ),
    );
  }
}
