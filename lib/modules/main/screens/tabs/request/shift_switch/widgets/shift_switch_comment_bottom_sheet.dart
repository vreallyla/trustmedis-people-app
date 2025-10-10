import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchCommentBottomSheet extends StatelessWidget {
  const ShiftSwitchCommentBottomSheet(
      {super.key, this.comment, required this.status});

  final String? comment;
  final String status;

  @override
  Widget build(BuildContext context) {
    final c = TextEditingController(text: comment);

    final kDesc = ShiftSwitchVars.comment;

    return ButtomSheetCavas(
        title: status,
        height: 192,
        child: Column(
          children: [
            // START: DESC
            SizedBox(
              width: double.infinity,
              height: 126,
              child: InputTextArea(
                controller: c,
                label: ShiftSwitchLabel.description,
                isSmall: true,
                name: kDesc,
                placeholder: 'Isi deskripsi sebagai catatan',
                withoutEnterSpace: true,
                disabled: true,
              ),
            ),
            // END: DESC

            ButtonPrimary(
              width: double.infinity,
              textButton: 'Tutup',
              onPressed: Get.back,
              level: ButtonLevel.md,
            ),
          ],
        ));
  }
}
