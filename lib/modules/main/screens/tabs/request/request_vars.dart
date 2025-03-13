import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/leave_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/permission_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/shift_switch_accept_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/shift_switch_req_screen.dart';

class RequestVars {
  static String kPermission = 'permission';
  static String kLeave = 'leave';
  static String kOvertime = 'overtime';
  static String kShift = 'shift';
  static String k2ShiftSwitch = 'shift-switch';
  static String k2ShiftAccept = 'shift-accept';

  final routesNested = [
    RequestRoutes(name: kPermission, screen: const PermissionScreen()),
    RequestRoutes(name: kLeave, screen: const LeaveScreen()),
    RequestRoutes(name: kOvertime, screen: const OvertimeScreen()),
    RequestRoutes(
        isHidden: true,
        name: k2ShiftAccept,
        screen: const ShiftSwitchAcceptScreen()),
    RequestRoutes(
        isHidden: true,
        name: k2ShiftSwitch,
        screen: const ShiftSwitchReqScreen()),
    RequestRoutes(
      name: kShift,
      screen: const ShiftScreen(),
      children: [
        RequestRoutes(
            name: k2ShiftAccept, screen: const ShiftSwitchAcceptScreen()),
        RequestRoutes(
            name: k2ShiftSwitch, screen: const ShiftSwitchReqScreen()),
      ],
    ),
    // RequestRoutes(name: permissionKey),
  ];
}

class RequestRoutes {
  final String name;
  final Widget screen;
  final bool isHidden;
  final List<RequestRoutes> children;

  RequestRoutes({
    required this.name,
    required this.screen,
    this.isHidden = false,
    this.children = const [],
  });
}
