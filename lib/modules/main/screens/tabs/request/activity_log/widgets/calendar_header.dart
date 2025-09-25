import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_month_year_bottom_sheet.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/controller/activity_log_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ActivityLogCalendarHeader extends StatelessWidget {
  const ActivityLogCalendarHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ActivityLogController>();
    return Obx(
      () {
        final focusDate = controller.focusMonth.value;
        final label = getMonthYear(date: focusDate);

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _HeaderButton(
              icon: Icons.chevron_left,
              onTap: controller.goToPreviousMonth,
            ),
            GestureDetector(
              onTap: () {
                Get.bottomSheet(
                  InputMonthYearButtomSheet(
                    value: controller.focusMonth.value,
                    onSubmit: controller.selectMonth,
                  ),
                  isScrollControlled: true,
                );
              },
              child: MText(
                text: label,
                level: MTextLevel.md,
                color: MColors.grey.l9,
                isBold: true,
              ),
            ),
            _HeaderButton(
              icon: Icons.chevron_right,
              onTap: controller.goToNextMonth,
            ),
          ],
        );
      },
    );
  }
}

class _HeaderButton extends StatelessWidget {
  const _HeaderButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(
        icon,
        size: 28,
        color: MColors.dark.l5,
      ),
    );
  }
}
