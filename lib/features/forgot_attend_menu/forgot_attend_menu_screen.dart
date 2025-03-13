import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ForgotAttendMenuScreen extends StatelessWidget {
  const ForgotAttendMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ScaffoldTransaction(
      withScroll: false,
      bgColor: Colors.white,
      withoutPaddingVertical: true,
      title: 'Lupa Absensi',
      child: Column(
        children: [
          ButtonCard(
            title: ForgotAttendVars.title,
            imageUrl: 'tabler:report-search',
            imageBg: MColors.orange.l0,
            imageType: ButtonCardType.iconify,
            imageColor: MColors.orange.l6,
            hasHr: true,
            hasChevron: true,
            onPressed: () => Get.toNamed(RouteKeys().forgotAttend),
          ),
          ButtonCard(
            title: ForgotOvertimeVars.title,
            imageUrl: 'tabler:arrow-autofit-content',
            imageBg: MColors.blue.l0,
            imageType: ButtonCardType.iconify,
            imageColor: MColors.blue.l5,
            hasHr: true,
            hasChevron: true,
            onPressed: () => Get.toNamed(
              RouteKeys().forgotOvertime,
            ),
          ),
        ],
      ),
    );
  }
}
