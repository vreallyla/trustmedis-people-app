import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badget_basic_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/button_group/input_button_group_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class PermissionVars {
  static List<PermissionData> data = [
    PermissionData(
      title: 'Izin Kuliah',
      subtitle: '20 Januari 2024',
      badge: BadgeBasicModel(
        text: 'Approved',
        imgUrl: Assets.iconStatusCheck,
        bgColor: MColors.secondary.l1,
        textColor: MColors.secondary.l6,
      ),
    ),
    PermissionData(
      title: 'Izin Pulang Cepat',
      subtitle: '19 Januari 2024',
      badge: BadgeBasicModel(
        text: 'Pending',
        imgUrl: Assets.iconStatusPending,
        bgColor: MColors.yellow.l2,
        textColor: MColors.yellow.l8,
      ),
    ),
    PermissionData(
      title: 'Izin Terlambat',
      subtitle: '18 Januari 2024',
      badge: BadgeBasicModel(
        text: 'Rejected',
        imgUrl: Assets.iconStatusTimes,
        bgColor: MColors.red.l0,
        textColor: MColors.red.l6,
      ),
    ),
  ];

  static List<InputButtonGroupModel> statusOpts = [
    InputButtonGroupModel(value: 'pending', label: 'Pending'),
    InputButtonGroupModel(value: 'apporved', label: 'Approved'),
    InputButtonGroupModel(value: 'rejected', label: 'Rejected'),
  ];
}

class PermissionData {
  final String title;
  final String subtitle;
  final BadgeBasicModel badge;

  PermissionData({
    required this.title,
    required this.subtitle,
    required this.badge,
  });
}
