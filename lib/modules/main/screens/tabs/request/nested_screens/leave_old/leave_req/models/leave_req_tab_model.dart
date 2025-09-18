import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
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

class LeaveReqTabModel {
  static BadgeBasicModel getTabWidget(String statusKey) {
    final List<BadgeWidgetByKeyType> resources = [
      BadgeWidgetByKeyType(
        key: RLeaveQuery.statusApproved,
        widget: BadgeBasicModel(
          text: 'Approved',
          imgUrl: Assets.iconStatusCheck,
          bgColor: MColors.secondary.l1,
          textColor: MColors.secondary.l6,
        ),
      ),
      BadgeWidgetByKeyType(
        key: RLeaveQuery.statusPending,
        widget: BadgeBasicModel(
          text: 'Pending',
          imgUrl: Assets.iconStatusPending,
          bgColor: MColors.yellow.l2,
          textColor: MColors.yellow.l8,
        ),
      ),
      BadgeWidgetByKeyType(
        key: RLeaveQuery.statusRejected,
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
      value: RLeaveQuery.statusPending,
      iconAsset: Assets.iconClockMini,
    ),
    Tab1Model(
      label: 'Approved',
      value: RLeaveQuery.statusApproved,
      iconAsset: Assets.iconCheckMini,
    ),
    Tab1Model(
      label: 'Rejected',
      value: RLeaveQuery.statusRejected,
      iconAsset: Assets.iconTimesMini,
    ),
  ];

  static List<InputButtonGroupModel> buttonInputOpts = [
    InputButtonGroupModel(value: RLeaveQuery.statusPending, label: 'Pending'),
    InputButtonGroupModel(value: RLeaveQuery.statusApproved, label: 'Approved'),
    InputButtonGroupModel(value: RLeaveQuery.statusRejected, label: 'Rejected'),
  ];
}
