import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badget_basic_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ShiftSwitchVars {
  static String tPending = 'pending';
  static String tApproved = 'approved';
  static String tRejected = 'rejected';

  static List<ShiftSwitchData> data = [
    ShiftSwitchData(
      title: 'Shift Switch',
      subtitle: '20 Januari 2024',
      badge: BadgeBasicModel(
        text: 'Approved',
        imgUrl: Assets.iconStatusCheck,
        bgColor: MColors.secondary.l1,
        textColor: MColors.secondary.l6,
      ),
    ),
    ShiftSwitchData(
      title: 'Shift Switch',
      subtitle: '19 Januari 2024',
      badge: BadgeBasicModel(
        text: 'Pending',
        imgUrl: Assets.iconStatusPending,
        bgColor: MColors.yellow.l2,
        textColor: MColors.yellow.l8,
      ),
    ),
    ShiftSwitchData(
      title: 'Shift Switch',
      subtitle: '18 Januari 2024',
      badge: BadgeBasicModel(
        text: 'Rejected',
        imgUrl: Assets.iconStatusTimes,
        bgColor: MColors.red.l0,
        textColor: MColors.red.l6,
      ),
    ),
  ];

  static List<Tab1Model> tabs = [
    Tab1Model(
      label: 'Pending',
      value: tPending,
      iconAsset: Assets.iconClockMini,
    ),
    Tab1Model(
      label: 'Approved',
      value: tApproved,
      iconAsset: Assets.iconCheckMini,
    ),
    Tab1Model(
      label: 'Rejected',
      value: tRejected,
      iconAsset: Assets.iconTimesMini,
    ),
  ];
}

class ShiftSwitchData {
  final String title;
  final String subtitle;
  final BadgeBasicModel badge;

  ShiftSwitchData({
    required this.title,
    required this.subtitle,
    required this.badge,
  });
}
