import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/t_approval_common_model.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_badge_status/t_badge_status_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TApprocalCommonCard extends StatelessWidget {
  const TApprocalCommonCard({super.key, required this.approval});

  final TApprovalCommongModel approval;

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
      width: 126,
      height: 140,
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        width: 126,
        alignment: Alignment.center,
        child: MSpacing(
          level: SpacingLevel.l2,
          child: Column(
            children: [
              ImageNetwork(
                width: 36,
                height: 36,
                isRounded: true,
                imageUrl: approval.photoUrl,
              ),
              const MSpacingGap(
                level: SpacingLevel.l1,
                symmetric: MSpacingType.vertical,
              ),
              MText(
                text: approval.name,
                level: MTextLevel.xxs,
                isBold: true,
                color: typographyDefaultColor,
                isElipsis: true,
              ),
              MText(
                text: approval.role,
                level: MTextLevel.xxs,
                color: typographyLightMoreColor,
                isElipsis: true,
              ),
              const MSpacingGap(
                level: SpacingLevel.l1,
                symmetric: MSpacingType.vertical,
              ),
              TBadgeStatus(byName: approval.status)
            ],
          ),
        ),
      ),
    );
  }
}
