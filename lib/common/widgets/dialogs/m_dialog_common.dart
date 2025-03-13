import 'dart:async';

import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_vars.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/widgets/m_dialog_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/widgets/m_dialog_scafold.dart';

class MDialogCommon extends StatefulWidget {
  const MDialogCommon({
    super.key,
    this.typeMsg = DialogMessageType.common,
    this.canClose = true,
    this.useTimer = true,
    this.title,
    this.iconSvgPath,
    required this.message,
    this.ms = 2500,
    this.onConfirmed,
    this.buttonChild,
  });

  final DialogMessageType typeMsg;
  final bool canClose;
  final bool useTimer;
  final String? title;
  final String? iconSvgPath;
  final String message;
  final int ms;
  final Widget? buttonChild;
  final void Function()? onConfirmed;

  @override
  State<MDialogCommon> createState() => _MDialogCommonState();
}

class _MDialogCommonState extends State<MDialogCommon> {
  final dialogC = Get.find<DialogMessageConttroler>();
  Timer? timer;

  final vars = MDialogVars();

  @override
  void initState() {
    // timer = Timer(Duration(milliseconds: widget.ms), () {
    //   timerClose();
    // });
    super.initState();
  }

  @override
  void dispose() {
    if (timer != null) timer!.cancel();

    super.dispose();
  }

  final double borderRadius = 20;

  void goBack() {
    dialogC.removeCurrentDialog(
      {
        "typeMsg": widget.typeMsg,
        "message": widget.message,
        "ms": widget.ms,
        "canClose": widget.canClose,
      }.toString(),
      onConfirmed: widget.onConfirmed,
    );
  }

  String getTitle() {
    late String setTitle;

    if (widget.title == null) {
      if (widget.typeMsg == DialogMessageType.common) setTitle = 'Success';
      if (widget.typeMsg == DialogMessageType.error) setTitle = 'Error';
    } else {
      setTitle = widget.title!;
    }

    return setTitle;
  }

  String getIcon() {
    late String setIcon;

    if (widget.iconSvgPath == null) {
      if (widget.typeMsg == DialogMessageType.success) {
        setIcon = Assets.dialogSuccess;
      }
      if (widget.typeMsg == DialogMessageType.common) {
        setIcon = Assets.dialogMessage;
      }
      if (widget.typeMsg == DialogMessageType.error) {
        setIcon = Assets.dialogError;
      }
    } else {
      setIcon = widget.iconSvgPath!;
    }

    return setIcon;
  }

  void timerClose() {
    if (!widget.useTimer) return;

    goBack();
  }

  @override
  Widget build(BuildContext context) {
    return MDialogScafold(
      onBack: () {
        if (!widget.canClose) return;
        goBack();
      },
      child: MDialogCanvas(
        title: getTitle(),
        message: widget.message,
        icon: getIcon(),
        footerWidget: Column(
          children: [
            ButtonPrimary(
              level: ButtonLevel.md,
              isDanger: widget.typeMsg == DialogMessageType.error,
              textButton:
                  widget.typeMsg == DialogMessageType.error ? 'Okay' : 'Okay',
              onPressed: goBack,
              width: double.infinity,
              child: widget.buttonChild,
            ),
          ],
        ),
      ),
    );
  }
}
