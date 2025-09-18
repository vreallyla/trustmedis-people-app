import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badget_basic_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

enum TBadgeStatusEnum {
  pending,
  approved,
  rejected,
  undefined,
}

class TBadgeStatusRow {
  final TBadgeStatusEnum key;
  final BadgeBasicModel widget;
  const TBadgeStatusRow({
    required this.key,
    required this.widget,
  });
}

class TBadgeStatusModel {
  static String pending = 'PENDING';
  static String approved = 'APPROVED';
  static String rejected = 'REJECTED';

  List<TBadgeStatusRow> resources = [
    TBadgeStatusRow(
      key: TBadgeStatusEnum.approved,
      widget: BadgeBasicModel(
        text: 'Approved',
        imgUrl: Assets.iconStatusCheck,
        bgColor: MColors.secondary.l1,
        textColor: MColors.secondary.l6,
      ),
    ),
    TBadgeStatusRow(
      key: TBadgeStatusEnum.pending,
      widget: BadgeBasicModel(
        text: 'Pending',
        imgUrl: Assets.iconStatusPending,
        bgColor: MColors.yellow.l2,
        textColor: MColors.yellow.l8,
      ),
    ),
    TBadgeStatusRow(
      key: TBadgeStatusEnum.rejected,
      widget: BadgeBasicModel(
        text: 'Rejected',
        imgUrl: Assets.iconStatusTimes,
        bgColor: MColors.red.l0,
        textColor: MColors.red.l6,
      ),
    ),
    TBadgeStatusRow(
      key: TBadgeStatusEnum.undefined,
      widget: BadgeBasicModel(
        text: 'Undefined',
        imgUrl: Assets.iconStatusTimes,
        bgColor: MColors.grey.l0,
        textColor: MColors.grey.l6,
      ),
    ),
  ];

  TBadgeStatusRow getResource({TBadgeStatusEnum? byEnum, String? byName}) {
    TBadgeStatusEnum? getEnum = byEnum;

    if (getEnum == null) {
      if (pending == byName) {
        getEnum = TBadgeStatusEnum.pending;
      } else if (approved == byName) {
        getEnum = TBadgeStatusEnum.approved;
      } else if (rejected == byName) {
        getEnum = TBadgeStatusEnum.rejected;
      } else {
        getEnum = TBadgeStatusEnum.undefined;
      }
    }

    return resources.firstWhere((element) => element.key == getEnum);
  }
}
