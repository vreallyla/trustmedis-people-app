import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badget_basic_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

abstract class LeaveVars {
  static final BadgeBasicModel badgeLeaveTypeUnset = BadgeBasicModel(
      text: 'Please select your leave type',
      imgUrl: Assets.iconIntruction,
      bgColor: MColors.grey.l0,
      textColor: MColors.grey.l6);

  static BadgeBasicModel badgeLeaveTypeHasVal(String name, int total) {
    return BadgeBasicModel(
        text: '$name balance is $total days',
        imgUrl:
            total > 0 ? Assets.iconIntructionGreen : Assets.iconIntructionRed,
        bgColor: total > 0 ? MColors.green.l0 : MColors.red.l0,
        textColor: total > 0 ? MColors.green.l6 : MColors.red.l6);
  }
}
