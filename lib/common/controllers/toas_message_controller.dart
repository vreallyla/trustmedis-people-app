import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';

class ToastMessageConttroler extends GetxController {
  final toastMessageTypes = <ToastMessageModel>[].obs;
  final RxString showingToastOn = ''.obs;

  /// made this if you need cancel you worker
  late Worker debounceToastEngine;

  @override
  onInit() {
    debounceToastEngine = ever(
      toastMessageTypes,
      (val) {
        // declare: show toast message cond
        final dataEmpty = val.isEmpty;
        final parseFirstEl = !dataEmpty
            ? {
                "typeMsg": val.first.typeMsg,
                "message": val.first.message,
                "ms": val.first.ms,
                "canClose": val.first.canClose,
              }.toString()
            : 'null';
        final toastStillShowing = parseFirstEl == showingToastOn.value;

        // exc:unecessary to showing toast
        if (dataEmpty || toastStillShowing) return;

        final first = val.first;

        // update temp: changes to first element -> for checking next movement
        showingToastOn.value = parseFirstEl;

        // open toast
        ToastHelpers().run(ToastMessageModel(
          message: (first.message),
          typeMsg: first.typeMsg,
          title: first.title,
          ms: first.ms,
          canClose: first.canClose,
        ));
      },
    );

    super.onInit();
  }

  void removeCurrentToast(String currDataString) async {
// close toast
    Get.back();

// exc: no need to update state management data
    if (currDataString != showingToastOn.value) return;

// remove toast current data -> for getting next toast when exists
    remove(0);
    showingToastOn.value = '';
  }

  @override
  void onClose() {
    disposeWorker();
    super.onClose();
  }

  void disposeWorker() {
    debounceToastEngine.dispose();
  }

  void add(ToastMessageModel msg) {
    // declare: add elemnet cond
    final dataNotEmpty = toastMessageTypes.isNotEmpty;

    // exc:unessacary to add element
    if (dataNotEmpty && toastMessageTypes.last.toString() == msg.toString()) {
      return;
    }

    toastMessageTypes.add(msg);
  }

  void remove(int index) {
    // exc:unessacary to remove element
    if (toastMessageTypes.isEmpty || toastMessageTypes.length <= index) return;

    toastMessageTypes.removeAt(index);
  }
}
