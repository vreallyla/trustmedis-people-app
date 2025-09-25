import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/controller/activity_log_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/widgets/activity_log_attendance_detail_bottom_sheet.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class CalendarGridItem extends StatelessWidget {
  const CalendarGridItem({super.key, required this.date});

  final DateTime date;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ActivityLogController>();

    return Obx(() {
      final isActiveMonth = controller.isActiveMonth(date);
      final status = controller.statusFor(date);
      final legend =
          status != null ? ActivityLogVars.legendStyles[status] : null;
      return GestureDetector(
        onTap: () {
          if (controller.loading.value) return;
          if (!isActiveMonth) return;

          controller.selectDate(date);

          Get.bottomSheet(
            const ActivityLogAttendanceDetailBottomSheet(),
            isScrollControlled: true,
          );
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: DateTime.now().year == date.year &&
                        DateTime.now().month == date.month &&
                        DateTime.now().day == date.day
                    ? MColors.blueIHC.l6
                    : null,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: MText(
                text: '${date.day}',
                align: TextAlign.center,
                level: MTextLevel.md,
                color: isActiveMonth
                    ? (DateTime.now().year == date.year &&
                            DateTime.now().month == date.month &&
                            DateTime.now().day == date.day
                        ? Colors.white
                        : MColors.grey.l9)
                    : MColors.grey.l4,
              ),
            ),
            SizedBox(height: controller.loading.value ? 4 : 6),
            Skeletonizer(
              enabled: controller.loading.value,
              child: Skeleton.replace(
                replacement: Bone.button(
                  width: 20,
                  height: 10,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: legend != null
                    ? Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: legend.indicatorColor.withAlpha(
                              ((isActiveMonth &&
                                              (controller
                                                      .filterStatus.isEmpty ||
                                                  controller.filterStatus
                                                      .contains(status))
                                          ? 1
                                          : .2) *
                                      255)
                                  .toInt()),
                          shape: BoxShape.circle,
                        ),
                      )
                    : const SizedBox(width: 8, height: 8),
              ),
            ),
          ],
        ),
      );
    });
  }
}
