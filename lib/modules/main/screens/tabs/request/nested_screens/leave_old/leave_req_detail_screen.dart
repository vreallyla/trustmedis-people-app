import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_leave_detail/t_leave_detail_screen.dart';

class LeaveReqDetailScreen extends StatelessWidget {
  const LeaveReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TLeaveDetailScreen(
      title: 'Leave',
      leaveId: int.parse((Get.parameters['id'] ?? '').toString()),
    );
  }
}
