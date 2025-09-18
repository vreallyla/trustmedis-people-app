import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/role_vars.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/leave_approval_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/shift_switch_approval_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/permission_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch/shift_switch_screen.dart';

import 'package:trustmedis_careezy/styles/m_colors.dart';

class ApprovalVars {
  static String kPermission = 'permission';
  static String kLeave = 'leave';
  static String kOvertime = 'overtime';
  static String kShiftSwitch = 'shift-switch';

  static String kShiftApprovalStaff = 'shift-approval-staff';

  static String k2ShiftSwitch = 'shift-switch-2';
  static String k2ShiftAccept = 'shift-accept-2';

  final mainC = Get.find<MainController>();

  final routesNested = [
    // staff
    ApprovalRoutes(
      name: kShiftApprovalStaff,
      screen: const ShiftSwitchApprovalScreen(),
    ),

    // others
    ApprovalRoutes(name: kPermission, screen: const PermissionScreen()),
    ApprovalRoutes(name: kLeave, screen: const LeaveApprovalScreen()),
    ApprovalRoutes(name: kOvertime, screen: const OvertimeScreen()),
    ApprovalRoutes(name: kShiftSwitch, screen: const ShiftSwitchScreen()),
  ];

  List<ApprovalMenu> menuList() => [
        ApprovalMenu(
          buttonWidget: ButtonCard(
            imageUrl: Assets.approvalShift,
            title: 'Switch Shift',
            imageBg: MColors.orange.l0,
            imageType: ButtonCardType.assetSvg,
            hasHr: true,
            hasChevron: true,
            onPressed: () {
              mainC.addNextRoute(kShiftApprovalStaff);
            },
          ),
          roleCodeAccess: [RoleVars.cStaff],
        ),
        ApprovalMenu(
          roleCodeAccess: [RoleVars.cPimpinan],
          buttonWidget: ButtonCard(
            imageUrl: Assets.approvalMenuPermission,
            title: 'Permission',
            imageBg: MColors.blue.l0,
            imageType: ButtonCardType.assetSvg,
            hasHr: true,
            hasChevron: true,
            onPressed: () {
              mainC.addNextRoute(kPermission);
            },
          ),
        ),
        ApprovalMenu(
          roleCodeAccess: [RoleVars.cStaff, RoleVars.cPimpinan],
          buttonWidget: ButtonCard(
            imageUrl: Assets.approvalMenuLeave,
            title: 'Leave',
            imageBg: MColors.secondary.l1,
            imageType: ButtonCardType.assetSvg,
            hasHr: true,
            hasChevron: true,
            onPressed: () {
              mainC.addNextRoute(kLeave);
            },
          ),
        ),
        ApprovalMenu(
          roleCodeAccess: [RoleVars.cPimpinan],
          buttonWidget: ButtonCard(
            imageUrl: Assets.approvalOvertime,
            title: 'Overtime',
            imageBg: MColors.violet.l0,
            imageType: ButtonCardType.assetSvg,
            hasHr: true,
            hasChevron: true,
            onPressed: () {
              mainC.addNextRoute(kOvertime);
            },
          ),
        ),
        ApprovalMenu(
          roleCodeAccess: [RoleVars.cPimpinan],
          buttonWidget: ButtonCard(
            imageUrl: Assets.approvalShift,
            title: 'Shift',
            imageBg: MColors.orange.l0,
            imageType: ButtonCardType.assetSvg,
            hasHr: true,
            hasChevron: true,
            onPressed: () {
              mainC.addNextRoute(kShiftApprovalStaff);
            },
          ),
        )
      ];
}

class ApprovalRoutes {
  final String name;
  final Widget screen;
  final List<String> roleCodeAccess;
  final List<ApprovalRoutes> children;

  ApprovalRoutes({
    required this.name,
    this.roleCodeAccess = const [],
    required this.screen,
    this.children = const [],
  });
}

class ApprovalMenu {
  final Widget buttonWidget;
  final List<String> roleCodeAccess;

  ApprovalMenu({
    this.roleCodeAccess = const [],
    required this.buttonWidget,
  });
}
