import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_switch_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';

import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_form_textarea.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/shift_switch_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchReqDetailController extends GetxController {
  final loading = true.obs;
  final loadingCancel = false.obs;

  final String? id = Get.parameters['id'];
  final gql = GraphQLHelper();

  final dataC = Get.find<ShiftSwitchDataController>();

  final formHelpers = FormHelpers(formData: {
    ShiftSwitchVars.cancellationReason: TextEditingController().obs,
  });

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final details = <String, dynamic>{}.obs;
  final comment = '-'.obs;
  final employeeDetails = <String, dynamic>{}.obs;

  final canCheckInCheckOut = false.obs;

  // Timer for interval date & time
  Timer? dateInterval;

  @override
  void onInit() {
    super.onInit();

    getDetails();
    runInterval();
  }

  @override
  onClose() {
    if (dateInterval != null) dateInterval!.cancel();
    super.onClose();
  }

  void onEdit() async {
    if (details[ShiftSwitchVars.status] != 'PENDING') return;
    if (dateInterval != null) dateInterval!.cancel();
    await Get.toNamed(RouteKeys().shiftSwitchEdit.replaceAll(':id', id ?? ''));
    runInterval();
  }

  void onOpenCancelFormBottomSheet() {
    final kDesc = ShiftSwitchVars.cancellationReason;
    formHelpers.formData[kDesc].value.text = '';

    Get.bottomSheet(
      BottomSheetFormTextArea(
        labelReason: 'Pembatalan',
        onSubmit: onCancel,
        controller: formHelpers.getTextController(kDesc),
        name: kDesc,
        formHelpers: formHelpers,
      ),
      isScrollControlled: true,
    );
  }

  void onCancel() async {
    final kDesc = ShiftSwitchVars.cancellationReason;
    closeKeyboard();
    if (!formHelpers.isValidateValid()) return;

    loadingCancel.value = true;
    Get.back();

    try {
      final fetch = await gql.run(
        RShiftSwitchQuery.cancelReq,
        showError: false,
        isMutate: true,
        variables: {
          'input': {
            'shiftChangeID': id,
            kDesc: formHelpers.getTextController(kDesc).text,
          }
        },
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      if (fetch['__typename'] != 'ShiftChange') {
        Get.offNamed(RouteKeys().errorNotFound);
        return;
      }

      if (dataC.listCategory.value ==
          DataListWithDateAndCategoryFilterVars.statusRowAll) {
        dataC.listCategory.value =
            DataListWithDateAndCategoryFilterVars.statusRowCancel;
      } else {
        dataC.listCategory.value =
            DataListWithDateAndCategoryFilterVars.statusRowAll;
      }

      dialogC.add(const DialogMessageModel(
        title: 'Pembatalan Berhasil',
        message: 'Tukar berhasil dibatalkan',
        typeMsg: DialogMessageType.success,
      ));

      await getDetails();
    } catch (err) {
      if (GetKeys.checkError(err)) return;

      String defaultMsg =
          'Pembatalan tukar shift Anda gagal. Silakan coba lagi.';

      dialogC.add(DialogMessageModel(
        message: err is Map ? err['message'] ?? defaultMsg : defaultMsg,
        title: 'Pembatalan Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
    } finally {
      loadingCancel.value = false;
    }
  }

  void runInterval() {
    dateInterval = Timer.periodic(const Duration(seconds: 12), (_) {
      getDetails(withLoading: false);
    });
  }

  Future<void> getDetails({bool withLoading = true}) async {
    final String? id = Get.parameters['id'];

    if (withLoading) loading.value = true;

    if (id == null) {
      await Future.delayed(const Duration(milliseconds: 500));
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    final fetch =
        await gql.run(RShiftSwitchQuery.reqOne, variables: {'id': id});

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    // if (fetch['__typename'] != 'ShiftSwitchRequest') {
    //   Get.offNamed(RouteKeys().errorNotFound);
    //   return;
    // }

    employeeDetails.value = fetch['pegawaiPemohon'] ?? {};
    details.value = {
      ...(fetch),
      "comment": ((fetch['approvals'] ?? [])[0] ?? {})['comment'] ?? '-'
    };

    if (withLoading) loading.value = false;
  }
}
