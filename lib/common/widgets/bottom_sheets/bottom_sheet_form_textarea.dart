import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';

class BottomSheetFormTextArea extends StatelessWidget {
  const BottomSheetFormTextArea({
    super.key,
    required this.labelReason,
    required this.onSubmit,
    required this.controller,
    this.formHelpers,
    this.name = 'description',
  });

  final String labelReason;
  final void Function() onSubmit;
  final TextEditingController controller;
  final FormHelpers? formHelpers;
  final String name;

  @override
  Widget build(BuildContext context) {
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
                name: name,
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
