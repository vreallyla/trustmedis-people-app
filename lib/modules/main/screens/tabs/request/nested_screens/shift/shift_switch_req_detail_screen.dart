import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_shift_detail/t_shift_detail_screen.dart';

class ShiftSwitchReqDetailScreen extends StatelessWidget {
  const ShiftSwitchReqDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TShiftDetailScreen(
      title: 'Detail Switch Shift',
      shiftId: int.parse((Get.parameters['id'] ?? '').toString()),
    );
  }
}
