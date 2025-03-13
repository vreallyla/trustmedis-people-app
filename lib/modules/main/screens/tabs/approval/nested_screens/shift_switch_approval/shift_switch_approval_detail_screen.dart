import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_shift_detail/t_shift_detail_screen.dart';

class ShiftSwitchApprovalDetailScreen extends StatelessWidget {
  const ShiftSwitchApprovalDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TShiftDetailScreen(
      title: 'Switch Shift',
      shiftId: int.parse((Get.parameters['shiftId'] ?? '').toString()),
      approvalId: int.parse((Get.parameters['approvalId'] ?? '').toString()),
    );
  }
}
