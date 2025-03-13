import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/approval_details/leave_approval_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveApprovalDetailFormBottomSheet extends StatefulWidget {
  const LeaveApprovalDetailFormBottomSheet({super.key, required this.status});

  final LeaveApprovalStatus status;

  @override
  State<LeaveApprovalDetailFormBottomSheet> createState() =>
      _LeaveApprovalDetailFormBottomSheetState();
}

class _LeaveApprovalDetailFormBottomSheetState
    extends State<LeaveApprovalDetailFormBottomSheet> {
  final c = Get.find<LeaveApprovalDetailController>();

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isApprove = widget.status == LeaveApprovalStatus.approved;
    final kDesc = LeaveVars.comment;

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
                label: LeaveLabel.description,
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
              onPressed: () => c.onSubmit(widget.status),
              level: ButtonLevel.md,
            ),
          ],
        ));
  }
}
