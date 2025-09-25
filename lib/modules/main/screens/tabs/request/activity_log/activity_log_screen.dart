import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/controller/activity_log_controller.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/widgets/calendar_days_of_week.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/widgets/calendar_grid.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/widgets/calendar_header.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/widgets/calendar_legend.dart';

class ActivityLogScreen extends StatelessWidget {
  const ActivityLogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ActivityLogController());

    return ScaffoldTransaction(
      onRefresh:  controller.getData,
      withScroll: true,
      // withoutPaddingVertical: true,
      title: ActivityLogVars.title,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ActivityLogCalendarHeader(),
            const SizedBox(height: 24),
            ActivityLogCalendarDaysOfWeek(),
            const SizedBox(height: 12),
            ActivityLogCalendarGrid(),
            const SizedBox(height: 28),
            const ActivityLogCalendarLegend(),
          ],
        ),
      ),
    );
  }
}
