import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

class DialogMessageConttroler extends GetxController {
  final dialogMessageTypes = <DialogMessageModel>[].obs;
  final RxString showingDialogOn = ''.obs;

  /// made this if you need cancel you worker
  late Worker debounceDialogEngine;

  @override
  onInit() {
    debounceDialogEngine = ever(
      dialogMessageTypes,
      (val) {
        // declare: show dialog message cond
        final dataEmpty = val.isEmpty;
        final parseFirstEl = !dataEmpty
            ? {
                "typeMsg": val.first.typeMsg,
                "message": val.first.message,
                "ms": val.first.ms,
                "canClose": val.first.canClose,
              }.toString()
            : 'null';
        final dialogStillShowing = parseFirstEl == showingDialogOn.value;

        // exc:unecessary to showing dialog
        if (dataEmpty || dialogStillShowing) return;

        final first = val.first;

        // update temp: changes to first element -> for checking next movement
        showingDialogOn.value = parseFirstEl;

        // open dialog
        DialogHelpers().run(DialogMessageModel(
          message: (first.message),
          typeMsg: first.typeMsg,
          title: first.title,
          ms: first.ms,
          canClose: first.canClose,
          iconSvgPath: first.iconSvgPath,
          buttonChild: first.buttonChild,
        ));
      },
    );

    super.onInit();
  }

  void removeCurrentDialog(
    String currDataString, {
    void Function()? onConfirmed,
  }) async {
    Logger().error({'message', onConfirmed});

    Get.back();
    if (onConfirmed != null) {
      onConfirmed();
    }

// exc: no need to update state management data
    if (currDataString != showingDialogOn.value) return;

// remove dialog current data -> for getting next dialog when exists
    remove(0);
    showingDialogOn.value = '';
  }

  @override
  void onClose() {
    disposeWorker();
    super.onClose();
  }

  void disposeWorker() {
    debounceDialogEngine.dispose();
  }

  void add(DialogMessageModel msg) {
    // declare: add elemnet cond
    final dataNotEmpty = dialogMessageTypes.isNotEmpty;

    // exc:unessacary to add element
    if (dataNotEmpty && dialogMessageTypes.last.toString() == msg.toString()) {
      dialogMessageTypes.value = [];
    }
    Logger().error('run add dialog message');

    // open dialog
    DialogHelpers().run(DialogMessageModel(
      message: (msg.message),
      typeMsg: msg.typeMsg,
      title: msg.title,
      ms: msg.ms,
      canClose: msg.canClose,
      iconSvgPath: msg.iconSvgPath,
      buttonChild: msg.buttonChild,
    ));

    // dialogMessageTypes.add(msg);
  }

  void remove(int index) {
    // exc:unessacary to remove element
    if (dialogMessageTypes.isEmpty || dialogMessageTypes.length <= index) {
      return;
    }

    dialogMessageTypes.removeAt(index);
  }
}
