import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/models/dialog_confirm_model.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/models/dialog_w_input_model.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_common.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_confirm.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_w_input.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_loading.dart';

class DialogHelpers {
  bool isLoadingShowing = false;

  void run(DialogMessageModel model) async {
    Get.dialog(
      barrierDismissible: false,
      MDialogCommon(
        message: model.message,
        iconSvgPath: model.iconSvgPath,
        title: model.title,
        canClose: model.canClose,
        typeMsg: model.typeMsg,
        onConfirmed: model.onConfirmed,
        buttonChild: model.buttonChild,
        ms: model.ms,
      ),
    );
  }

  void commingSoon() {
    run(const DialogMessageModel(
        message: 'Sayangnya masih dalam tahap pengembangan :(',
        title: 'Segera Hadir'));
  }

  void confirm(DialogConfirmModel model) async {
    Get.dialog(
        barrierDismissible: false,
        MDialogConfirm(
          message: model.message,
          title: model.title,
          isDanger: model.isDanger,
          iconSvgPath: model.iconSvgPath,
          onConfirmed: model.onConfirmed,
          buttonTextCancel: model.buttonTextCancel,
          buttonTextConfirm: model.buttonTextConfirm,
        ));
  }

  void withInput(DialogWithInputModel model) async {
    Get.dialog(
        barrierDismissible: false,
        MDialogWInput(
          label: model.label,
          isRequired: model.isRequired,
          message: model.message,
          title: model.title,
          isDanger: model.isDanger,
          iconSvgPath: model.iconSvgPath,
          onConfirmed: model.onConfirmed,
          buttonTextCancel: model.buttonTextCancel,
          buttonTextConfirm: model.buttonTextConfirm,
        ));
  }

  void showLoading() {
    if (isLoadingShowing) return;

    isLoadingShowing = true;
    Get.dialog(
      barrierDismissible: false,
      const MDialogLoading(),
    );
  }

  void closeLoading() {
    if (!isLoadingShowing) return;
    isLoadingShowing = false;

    if (Get.isDialogOpen == true) {
      Get.back();
    }
  }
}
