import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/role_vars.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_menu_icon.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/models/button_menu_icon_model.dart';
import 'package:trustmedis_careezy/modules/main/models/main_menu_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/approval_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/feature/feature_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/profile_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/request_screen.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

const String paramsMainTabs = 'tab';

class MainVars {
  static String tHome = 'Beranda';
  static String tFeature = 'Fitur';
  static String tRequest = 'Pengajuan';
  static String tApproval = 'Persetujuan';
  static String tProfile = 'Profile';

  static String sPermission = 'Permission';
  static String sShift = 'Shift';
  static String sAcceptShift = 'Accept Shift';

  static String sDispensation = 'Dispensasi';
  static String sSwitchShift = 'Ganti Shift';
  static String sOvertime = 'Lembur';
  static String sOutStation = 'Dinas Luar';
  static String sLeave = 'Cuti';
  static String sOthers = 'Lainnya';

  static final List<MainTabModel> menuList = [
    MainTabModel(
      name: tHome,
      roleCodeAccess: [
        RoleVars.cPimpinan,
        RoleVars.cStaff,
        RoleVars.cStaffFungsi,
      ],
      model: MainMenuModel(
        isActive: false,
        title: tHome,
        imgIcon: Assets.menuHome,
        imgIconActive: Assets.menuHomeActive,
      ),
    ),
    MainTabModel(
      name: tFeature,
      roleCodeAccess: [
        RoleVars.cPimpinan,
        RoleVars.cStaff,
        RoleVars.cStaffFungsi,
      ],
      model: MainMenuModel(
        isActive: false,
        title: tFeature,
        imgIcon: Assets.menuFeature,
        imgIconActive: Assets.menuFeatureActive,
      ),
    ),
    MainTabModel(
      name: tRequest,
      roleCodeAccess: [
        RoleVars.cStaffFungsi,
      ],
      model: MainMenuModel(
        title: tRequest,
        imgIcon: Assets.menuRequest,
        imgIconActive: Assets.menuRequestActive,
        isActive: false,
      ),
    ),
    // MainTabModel(
    //   name: tApproval,
    //   roleCodeAccess: [
    //     RoleVars.cStaff,
    //     RoleVars.cPimpinan,
    //   ],
    //   model: MainMenuModel(
    //     title: tApproval,
    //     imgIcon: Assets.menuRequest,
    //     imgIconActive: Assets.menuRequestActive,
    //     isActive: false,
    //   ),
    // ),
    MainTabModel(
      name: tProfile,
      roleCodeAccess: [
        RoleVars.cPimpinan,
        RoleVars.cStaff,
        RoleVars.cStaffFungsi,
      ],
      model: MainMenuModel(
        title: tProfile,
        imgIcon: Assets.menuProfile,
        imgIconActive: Assets.menuProfileActive,
        isActive: false,
      ),
    ),
  ];

  static final Map<String, Widget> menuContent = {
    tHome: const HomeScreen(),
    tFeature: const FeatureScreen(),
    tRequest: const RequestScreen(),
    tApproval: const ApprovalScreen(),
    tProfile: const ProfileScreen(),
  };

  final ButtonMenuIcon btnAttendance = ButtonMenuIcon(
    title: 'Attendance',
    imgUrl: Assets.menuAttends,
    imgBg: MColors.indigo.l0,
  );

  final btnPermission = ButtonMenuIconModel(
    title: sPermission,
    imgUrl: Assets.menuPermission,
    imgBg: MColors.orange.l0,
  );

  final btnLeave = ButtonMenuIconModel(
    title: sLeave,
    imgUrl: Assets.menuLeave,
    imgBg: MColors.secondary.l1,
  );

  final btnOthers = ButtonMenuIconModel(
    title: sOthers,
    imgUrl: Assets.menuOthers,
    imgBg: MColors.secondary.l1,
  );

  final btnOutStation = ButtonMenuIconModel(
    title: sOutStation,
    imgUrl: Assets.menuOutStation,
    imgBg: MColors.teal.l0,
  );

  final btnOvertime = ButtonMenuIconModel(
    title: sOvertime,
    imgUrl: Assets.menuOvertime,
    imgBg: MColors.teal.l0,
  );

  final ButtonMenuIcon btnApproval = ButtonMenuIcon(
    title: 'Approval',
    imgUrl: Assets.menuApproval,
    imgBg: MColors.violet.l0,
  );

  final btnShift = ButtonMenuIconModel(
    title: sShift,
    imgUrl: Assets.menuShift,
    imgBg: MColors.cyan.l0,
  );

  final btnDispensation = ButtonMenuIconModel(
    title: sDispensation,
    imgUrl: Assets.menuDispensation,
    imgBg: MColors.yellow.l0,
  );

  final btnSwitchShift = ButtonMenuIconModel(
    title: sSwitchShift,
    imgUrl: Assets.menuSwitchShift,
    imgBg: MColors.yellow.l0,
  );

  final btnAcceptShift = ButtonMenuIconModel(
    title: sAcceptShift,
    imgUrl: Assets.menuAcceptShift,
    imgBg: MColors.grape.l0,
  );

  static final List<Widget> menuShortcut = [
    ButtonMenuIcon(
      title: 'Attendance',
      imgUrl: Assets.menuAttends,
      imgBg: MColors.indigo.l0,
    ),
    ButtonMenuIcon(
      title: 'Permission',
      imgUrl: Assets.menuPermission,
      imgBg: MColors.orange.l0,
    ),
    ButtonMenuIcon(
      title: 'Leave',
      imgUrl: Assets.menuLeave,
      imgBg: MColors.secondary.l1,
    ),
    ButtonMenuIcon(
      title: 'Overtime',
      imgUrl: Assets.menuOvertime,
      imgBg: MColors.teal.l0,
    ),
    ButtonMenuIcon(
      title: 'Approval',
      imgUrl: Assets.menuApproval,
      imgBg: MColors.violet.l0,
    ),
    ButtonMenuIcon(
      title: 'Shift',
      imgUrl: Assets.menuShift,
      imgBg: MColors.cyan.l0,
    ),
    ButtonMenuIcon(
      title: 'Switch Shift',
      imgUrl: Assets.menuSwitchShift,
      imgBg: MColors.yellow.l0,
    ),
    ButtonMenuIcon(
      title: 'Accept Shift',
      imgUrl: Assets.menuAcceptShift,
      imgBg: MColors.grape.l0,
    ),
  ];
}

class MainTabModel {
  final String name;
  final List<String> roleCodeAccess;
  final MainMenuModel model;

  MainTabModel({
    required this.name,
    required this.roleCodeAccess,
    required this.model,
  });
}
