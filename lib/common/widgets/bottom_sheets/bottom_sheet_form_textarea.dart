import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class BottomSheetFormTextArea extends StatelessWidget {
  const BottomSheetFormTextArea({
    super.key,
    required this.labelReason,
    required this.onSubmit,
    required this.controller,
    this.formHelpers,
  });

  final String labelReason;
  final void Function() onSubmit;
  final TextEditingController controller;
  final FormHelpers? formHelpers;

  @override
  Widget build(BuildContext context) {
    final kDesc = DispensationVars.description;

    return ButtomSheetCavas(
        title: "Alasan $labelReason",
        height: 192,
        child: Column(
          children: [
            // START: DESC
            SizedBox(
              width: double.infinity,
              height: 126,
              child: InputTextArea(
                controller: controller,
                label: 'Deskripsi',
                isSmall: true,
                formHelpers: formHelpers,
                rules: const [InputTextAreaRules.required],
                name: kDesc,
                placeholder: 'Isi deskripsi sebagai catatan',
                withoutEnterSpace: true,
                isAutoFocus: true,
              ),
            ),
            // END: DESC

            ButtonPrimary(
              width: double.infinity,
              textButton: 'Kirim',
              onPressed: onSubmit,
              level: ButtonLevel.md,
            ),
          ],
        ));
  }
}
