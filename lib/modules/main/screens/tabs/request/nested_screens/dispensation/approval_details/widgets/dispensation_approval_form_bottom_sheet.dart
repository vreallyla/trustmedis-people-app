import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/approval_details/dispensation_approval_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationApprovalDetailFormBottomSheet extends StatelessWidget {
  const DispensationApprovalDetailFormBottomSheet(
      {super.key, required this.status});

  final DispensationApprovalStatus status;

  @override
  Widget build(BuildContext context) {
    final c = Get.find<DispensationApprovalDetailController>();

    final isApprove = status == DispensationApprovalStatus.approved;
    final kDesc = DispensationVars.description;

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
                label: DispensationLabel.description,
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
