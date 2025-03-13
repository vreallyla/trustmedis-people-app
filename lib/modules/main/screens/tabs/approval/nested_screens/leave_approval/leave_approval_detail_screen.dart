import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_leave_detail/t_leave_detail_screen.dart';

class LeaveApprovalDetailScreen extends StatelessWidget {
  const LeaveApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TLeaveDetailScreen(
      title: 'Detail',
      leaveId: int.parse((Get.parameters['leaveId'] ?? '').toString()),
      approvalId: int.parse((Get.parameters['approvalId'] ?? '').toString()),
    );
  }
}
