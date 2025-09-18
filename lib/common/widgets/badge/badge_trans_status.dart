import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_basic.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

enum BadgeTransStatusType { pending, approved, rejected }

class BadgeTransStatus extends StatelessWidget {
  const BadgeTransStatus({
    super.key,
    this.status = BadgeTransStatusType.pending,
  });

  final BadgeTransStatusType? status;

  @override
  Widget build(BuildContext context) {
    String getText() {
      if (BadgeTransStatusType.approved == status) return 'Approved';
      if (BadgeTransStatusType.pending == status) return 'Pending';
      return 'Pending';
    }

    String getImgUrl() {
      if (BadgeTransStatusType.pending == status) {
        return Assets.iconStatusPending;
      }
      if (BadgeTransStatusType.approved == status) {
        return Assets.iconStatusCheck;
      }
      return Assets.iconStatusTimes;
    }

    Color getTextColor() {
      if (BadgeTransStatusType.approved == status) return MColors.secondary.l1;
      if (BadgeTransStatusType.pending == status) return MColors.yellow.l0;
      return MColors.red.l0;
    }

    Color getBgColor() {
      if (BadgeTransStatusType.approved == status) return MColors.secondary.l6;
      if (BadgeTransStatusType.pending == status) return MColors.yellow.l8;
      return MColors.red.l6;
    }

    return BadgeBasic(
      imgUrl: getImgUrl(),
      text: getText(),
      bgColor: getBgColor(),
      textColor: getTextColor(),
    );
  }
}
