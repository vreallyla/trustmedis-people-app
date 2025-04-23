import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';

import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/req_details/forgot_attend_req_detail_controller.dart';

class ForgotAttendCancelFormBottomSheet extends StatefulWidget {
  const ForgotAttendCancelFormBottomSheet({super.key});

  @override
  State<ForgotAttendCancelFormBottomSheet> createState() =>
      _ForgotAttendCancelFormBottomSheetState();
}

class _ForgotAttendCancelFormBottomSheetState
    extends State<ForgotAttendCancelFormBottomSheet> {
  final c = Get.find<ForgotAttendReqDetailController>();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kDesc = ForgotAttendVars.cancellationReason;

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
                label: ForgotAttendLabel.description,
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
