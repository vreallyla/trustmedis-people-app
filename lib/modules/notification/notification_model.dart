import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';

enum NotificationEnum {
  attendance, // to  home main
  businessTripRequest, // to business trip approval details
  businessTripApproval, // to business trip request details
  businessTripParticipant, // to business trip request details
  businessTriSKPD, // to business trip request details
  leaveRequest, // to leave approval details
  leaveApproval, // to leave request details
  overtimeRequest, // to overtime approval details
  overtimeApproval, // to overtime request details
  overtimeAttendance, // to overtime request details
  dispensationRequest, // to dispensation approval details
  dispensationApproval, // to dispensation request details
  announcement, // to announcement details
  forgotAttendanceRequest, // to forgot attendance details
  forgotAttendanceApproval, // to forgot attendance details
  forgotOvertimeRequest, // to forgot Overtime details
  forgotOvertimeApproval, // to forgot Overtime details
  shiftChangeApproval, // to shift change details
  shiftChangeRequest, // to shift change details
  others,
}

class NotificationModel {
  final String title;
  final Widget? titleWidget;
  final void Function()? onDirect;
  final String id;
  final String? subtitle;
  final String? icon;
  final ButtonCardType iconType;
  final Color? iconBgColor;
  final Color? iconColor;
  final NotificationEnum type;

  NotificationModel({
    required this.title,
    this.titleWidget,
    this.onDirect,
    required this.id,
    this.subtitle,
    this.iconType = ButtonCardType.iconify,
    this.icon,
    this.iconBgColor,
    this.iconColor,
    required this.type,
  });
}
