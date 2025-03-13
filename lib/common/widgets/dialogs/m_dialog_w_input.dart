import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_vars.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/widgets/m_dialog_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/widgets/m_dialog_scafold.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_textarea.dart';

class MDialogWInput extends StatefulWidget {
  const MDialogWInput({
    super.key,
    this.isDanger = true,
    this.title,
    this.iconSvgPath,
    this.onConfirmed,
    required this.label,
    this.isRequired = false,
    required this.buttonTextConfirm,
    required this.buttonTextCancel,
    required this.message,
  });

  final void Function(String value)? onConfirmed;
  final bool isDanger;
  final String? title;
  final String? iconSvgPath;
  final String message;
  final String label;
  final bool isRequired;
  final String buttonTextConfirm;
  final String buttonTextCancel;

  @override
  State<MDialogWInput> createState() => _MDialogWInputState();
}

class _MDialogWInputState extends State<MDialogWInput> {
  final dialogC = Get.find<DialogMessageConttroler>();
  final vars = MDialogVars();

  final String kInput = 'text_value';

// init form utils
  final formHelpers = FormHelpers(formData: {
    'text_value': TextEditingController().obs,
  });

  void goBack() {
    Logger().info('message');
    Get.back();
  }

  String getIcon() {
    if (widget.iconSvgPath != null) return widget.iconSvgPath!;

    if (widget.isDanger) return Assets.dialogRemove;

    return Assets.dialogConfirm;
  }

  String getTitle() {
    if (widget.title != null) return widget.title!;

    return 'Confirmation';
  }

  void runConfirm() {
    if (widget.onConfirmed == null || !formHelpers.isValidateValid()) return;

    widget.onConfirmed!(formHelpers.getTextController(kInput).text);
  }

  @override
  Widget build(BuildContext context) {
    return MDialogScafold(
      onBack: goBack,
      child: MDialogCanvas(
        addHeight: 72,
        title: getTitle(),
        message: widget.message,
        icon: getIcon(),
        footerWidget: Row(
          children: [
            buttonActions()[0],
            const SizedBox(
              width: 12,
            ),
            buttonActions()[1],
          ],
        ),
        contentWidget: Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(
            horizontal: MDialogVars().paddingDefault,
          ),
          child: // START: TEXT INPUT
              InputTextArea(
            rules: widget.isRequired ? [InputTextAreaRules.required] : [],
            name: kInput,
            formHelpers: formHelpers,
            controller: formHelpers.getTextController(kInput),
            label: widget.label,
            heightInput: 64,
            isAutoFocus: true,
          ),
          // END: TEXT INPUT,
        ),
      ),
    );
  }

// reverse button positions
  List<Widget> buttonActions() {
    List<Widget> response = [
      Expanded(
        // cancel button
        child: ButtonBorder(
          textButton: widget.buttonTextCancel,
          onPressed: goBack,
          width: double.infinity,
          level: ButtonLevel.md,
        ),
      ),
      // confirm button
      Expanded(
        child: ButtonPrimary(
          isDanger: widget.isDanger,
          textButton: widget.buttonTextConfirm,
          onPressed: runConfirm,
          width: double.infinity,
          level: ButtonLevel.md,
        ),
      ),
    ];
    return widget.isDanger ? response.reversed.toList() : response;
  }
}
