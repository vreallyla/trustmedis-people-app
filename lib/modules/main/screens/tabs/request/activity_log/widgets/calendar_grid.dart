import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/controller/activity_log_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/widgets/grid/calendar_grid_item.dart';

class ActivityLogCalendarGrid extends StatelessWidget {
  const ActivityLogCalendarGrid({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ActivityLogController>();

    return Obx(() {
    

      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.monthDays.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7,
          mainAxisSpacing: 14,
          crossAxisSpacing: 10,
          mainAxisExtent: 56,
        ),
        itemBuilder: (context, index) {
          return CalendarGridItem(date: controller.monthDays[index]);
        },
      );
    });
  }
}
