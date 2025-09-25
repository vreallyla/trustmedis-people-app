import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ActivityLogCalendarDaysOfWeek extends StatelessWidget {
  const ActivityLogCalendarDaysOfWeek({
    super.key,
  });

  static const List<String> _labels = [
    'Min',
    'Sen',
    'Sel',
    'Rab',
    'Kam',
    'Jum',
    'Sab',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: MColors.grey.l0,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: _labels
            .map(
              (label) => Expanded(
                child: MText(
                  text: label,
                  align: TextAlign.center,
                  level: MTextLevel.sm,
                  color: MColors.grey.l7,
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
