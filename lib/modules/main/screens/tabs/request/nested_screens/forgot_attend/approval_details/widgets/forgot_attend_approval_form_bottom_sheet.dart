import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/approval_details/forgot_attend_approval_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/forgot_attend_vars.dart';

class ForgotAttendApprovalDetailFormBottomSheet extends StatelessWidget {
  const ForgotAttendApprovalDetailFormBottomSheet(
      {super.key, required this.status});

  final ForgotAttendApprovalStatus status;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ForgotAttendApprovalDetailController>();

    final isApprove = status == ForgotAttendApprovalStatus.approved;
    final kDesc = ForgotAttendVars.description;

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
              onPressed: () => c.onSubmit(status),
              level: ButtonLevel.md,
            ),
          ],
        ));
  }
}
