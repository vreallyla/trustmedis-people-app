import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badget_basic_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class BadgeWidgetByKeyType {
  final String key;
  final BadgeBasicModel widget;
  const BadgeWidgetByKeyType({
    required this.key,
    required this.widget,
  });
}

class ShiftSwitchReqTabModel {
  static String tPending = 'PENDING';
  static String tRejected = 'REJECTED';
  static String tApproved = 'APPROVED';

  static BadgeBasicModel getTabWidget(String statusKey) {
    final List<BadgeWidgetByKeyType> resources = [
      BadgeWidgetByKeyType(
        key: tApproved,
        widget: BadgeBasicModel(
          text: 'Approved',
          imgUrl: Assets.iconStatusCheck,
          bgColor: MColors.secondary.l1,
          textColor: MColors.secondary.l6,
        ),
      ),
      BadgeWidgetByKeyType(
        key: tPending,
        widget: BadgeBasicModel(
          text: 'Pending',
          imgUrl: Assets.iconStatusPending,
          bgColor: MColors.yellow.l2,
          textColor: MColors.yellow.l8,
        ),
      ),
      BadgeWidgetByKeyType(
        key: tRejected,
        widget: BadgeBasicModel(
          text: 'Rejected',
          imgUrl: Assets.iconStatusTimes,
          bgColor: MColors.red.l0,
          textColor: MColors.red.l6,
        ),
      ),
    ];

    if (!resources.any((element) => element.key == statusKey)) {
      Logger().error(statusKey);
      throw 'status key not found!';
    }

    return resources.firstWhere((element) => element.key == statusKey).widget;
  }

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

  static List<InputButtonGroupModel> buttonInputOpts = [
    InputButtonGroupModel(value: tPending, label: 'Pending'),
    InputButtonGroupModel(value: tApproved, label: 'Approved'),
    InputButtonGroupModel(value: tRejected, label: 'Rejected'),
  ];
}
