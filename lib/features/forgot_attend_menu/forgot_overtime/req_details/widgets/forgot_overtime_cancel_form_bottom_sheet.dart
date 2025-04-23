import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/req_details/forgot_overtime_req_detail_controller.dart';


class ForgotOvertimeCancelFormBottomSheet extends StatefulWidget {
  const ForgotOvertimeCancelFormBottomSheet({super.key});

  @override
  State<ForgotOvertimeCancelFormBottomSheet> createState() =>
      _ForgotOvertimeCancelFormBottomSheetState();
}

class _ForgotOvertimeCancelFormBottomSheetState
    extends State<ForgotOvertimeCancelFormBottomSheet> {
  final c = Get.find<ForgotOvertimeReqDetailController>();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final kDesc = ForgotOvertimeVars.cancellationReason;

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
                label: ForgotOvertimeLabel.description,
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
