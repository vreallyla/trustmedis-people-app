import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_basic.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_badge_status/t_badge_status_model.dart';

class TBadgeStatus extends StatelessWidget {
  const TBadgeStatus({
    super.key,
    this.byName,
    this.byEnum,
  });

  final String? byName;
  final TBadgeStatusEnum? byEnum;

  @override
  Widget build(BuildContext context) {
    final refs =
        TBadgeStatusModel().getResource(byName: byName, byEnum: byEnum);

    return BadgeBasic(
      text: refs.widget.text,
      imgUrl: refs.widget.imgUrl,
      bgColor: refs.widget.bgColor,
      textColor: refs.widget.textColor,
    );
  }
}
