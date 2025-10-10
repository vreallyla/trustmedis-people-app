import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/leave_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_screen.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/permission/permission_screen.dart';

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
