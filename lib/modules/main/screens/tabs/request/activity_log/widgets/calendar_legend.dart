import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/controller/activity_log_controller.dart';

class ActivityLogCalendarLegend extends StatelessWidget {
  const ActivityLogCalendarLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ActivityLogController>();

    final legends = ActivityLogVars.legendStyles.values.toList();

    return Row(
      children: [
        for (var i = 0; i < legends.length; i++)
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: i == 0 ? 0 : 4,
                right: i == legends.length - 1 ? 0 : 4,
              ),
              child: Obx(
                () => InkWell(
                  onTap: () {
                    final filters = controller.filterStatus;
                    final key =
                        ActivityLogVars.legendStyles.keys.elementAtOrNull(i);
                    final isChecked =
                        filters.any((keyActive) => keyActive == key);

                    if (isChecked) {
                      filters.clear();
                    } else {
                      filters.value = [key!];
                    }
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    decoration: BoxDecoration(
                      color: legends[i].backgroundColor.withAlpha(
                          ((controller.filterStatus.isEmpty ||
                                          controller.filterStatus.contains(
                                              ActivityLogVars.legendStyles.keys
                                                  .elementAtOrNull(i))
                                      ? 1
                                      : .3) *
                                  255)
                              .toInt()),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: legends[i].indicatorColor.withAlpha(
                                ((controller.filterStatus.isEmpty ||
                                                controller.filterStatus
                                                    .contains(ActivityLogVars
                                                        .legendStyles.keys
                                                        .elementAtOrNull(i))
                                            ? 1
                                            : .3) *
                                        255)
                                    .toInt()),
                            shape: BoxShape.circle,
                          ),
                        ),
                        MSpacingGap(
                          level: SpacingLevel.l1,
                        ),
                        MText(
                          text: legends[i].label,
                          isElipsis: true,
                          level: MTextLevel.xs,
                          color: Colors.black.withAlpha(((controller
                                              .filterStatus.isEmpty ||
                                          controller.filterStatus.contains(
                                              ActivityLogVars.legendStyles.keys
                                                  .elementAtOrNull(i))
                                      ? 1
                                      : .3) *
                                  255)
                              .toInt()),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
