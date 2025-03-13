import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/approval_details/forgot_overtime_approval_detail_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';

class ForgotOvertimeApprovalDetailFormBottomSheet extends StatelessWidget {
  const ForgotOvertimeApprovalDetailFormBottomSheet(
      {super.key, required this.status});

  final ForgotOvertimeApprovalStatus status;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ForgotOvertimeApprovalDetailController>();

    final isApprove = status == ForgotOvertimeApprovalStatus.approved;
    final kDesc = ForgotOvertimeVars.description;

    return ButtomSheetCavas(
        title: "Alasan ${isApprove ? 'Disetujui' : 'Ditolak'}",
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
              onPressed: () => c.onSubmit(status),
              level: ButtonLevel.md,
            ),
          ],
        ));
  }
}
