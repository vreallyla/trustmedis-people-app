import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_back_or_submit_form.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/notification/notification_controller.dart';
import 'package:trustmedis_careezy/modules/notification/notification_vars.dart';

class NotificationFilterBottomSheet extends StatelessWidget {
  const NotificationFilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<NotificationController>();

    final String kDateStart = NotificationVars.dateStart;
    final String kDateEnd = NotificationVars.dateEnd;

    return ButtomSheetCavas(
        title: 'Filter',
        height: 280,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GAP
            const MSpacingGap(
              level: SpacingLevel.l1,
            ),

            // TITLE
            const MText(
              text: 'Periode',
              isBold: true,
              level: MTextLevel.sm,
            ),

            // GAP
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),

            // START: INPUT DATE
            InputDate(
              name: kDateStart,
              withBottomSheet: true,
              lastDate: dateAddTime(from: DateTime.now(), days: 364 * 20),
              rules: const [InputDateRules.required],
              label: NotificationLabel.dateStart,
              isSmall: true,
              formHelpers: c.formHelpers,
              value: c.formHelpers.getDateValues(kDateStart),
              placeholder: 'Pilih Tanggal',
            ),
            // END: INPUT DATE

            // START: INPUT DATE
            InputDate(
              name: kDateEnd,
              withBottomSheet: true,
              lastDate: dateAddTime(from: DateTime.now(), days: 364 * 20),
              rules: const [InputDateRules.required],
              label: NotificationLabel.dateEnd,
              isSmall: true,
              formHelpers: c.formHelpers,
              value: c.formHelpers.getDateValues(kDateEnd),
              placeholder: 'Pilih Tanggal',
            ),
            // END: INPUT DATE

            ButtonBackOrSubmitForm(
              onBack: c.resetFilter,
              onSubmit: c.submitFilter,
              withoutHorizontalPadding: true,
              textBack: 'Reset',
              textSubmit: 'Terapkan',
            )
          ],
        ));
  }
}
