import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/overtime_request_detail_controller.dart';

class OvertimeCancelFormBottomSheet extends StatefulWidget {
  const OvertimeCancelFormBottomSheet({super.key});

  @override
  State<OvertimeCancelFormBottomSheet> createState() =>
      _OvertimeCancelFormBottomSheetState();
}

class _OvertimeCancelFormBottomSheetState
    extends State<OvertimeCancelFormBottomSheet> {
  final c = Get.find<OvertimeReqDetailController>();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kDesc = OvertimeVars.cancellationReason;

    return ButtomSheetCavas(
        title: "Alasan Pembatalan",
        height: 192,
        child: Column(
          children: [
            // START: DESC
            SizedBox(
              width: double.infinity,
              height: 126,
              child: InputTextArea(
                controller: c.formHelpers.getTextController(kDesc),
                label: OvertimeLabel.description,
                isSmall: true,
                formHelpers: c.formHelpers,
                rules: const [InputTextAreaRules.required],
                name: kDesc,
                placeholder: 'Isi deskripsi sebagai catatan',
                withoutEnterSpace: true,
              ),
            ),
            // END: DESC

            ButtonPrimary(
              width: double.infinity,
              textButton: 'Kirim',
              onPressed: c.onCancel,
              level: ButtonLevel.md,
            ),
          ],
        ));
  }
}
