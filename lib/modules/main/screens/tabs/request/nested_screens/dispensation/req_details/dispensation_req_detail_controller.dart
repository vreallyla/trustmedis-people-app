import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_dispensation_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';

import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_form_textarea.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/data/dispensation_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationReqDetailController extends GetxController {
  final loading = true.obs;
  final loadingCancel = false.obs;

  final id = Get.parameters['id'];

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final dataC = Get.find<DispensationDataController>();

  final details = <String, dynamic>{}.obs;
  final comment = '-'.obs;
  final employeeDetails = <String, dynamic>{}.obs;

  final canCheckInCheckOut = false.obs;

  final formHelpers = FormHelpers(formData: {
    DispensationVars.cancellationReason: TextEditingController().obs,
  });

  // Timer for interval date & time
  Timer? dateInterval;

  @override
  void onInit() {
    super.onInit();

    getDetails();
    // runInterval();
  }

  @override
  onClose() {
    if (dateInterval != null) dateInterval!.cancel();
    super.onClose();
  }

  void runInterval() {
    dateInterval = Timer.periodic(const Duration(seconds: 20), (_) {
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
        await gql.run(RDispensationQuery.reqOne, variables: {'id': id});

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'DispensationRequest') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    employeeDetails.value = fetch['employee'] ?? {};
    details.value = {
      ...(fetch),
      "comment": ((fetch['approvals'] ?? [])[0] ?? {})['comment'] ?? '-'
    };

    if (withLoading) loading.value = false;
  }

  // Function to handle location check event
  Future<Map> checkLocEvent() async {
    final getLoc = await loc.determinePosition();

    final vars = {
      "checkin_map": "${getLoc.location.latitude},${getLoc.location.longitude}",
    };

    await Future.delayed(const Duration(milliseconds: 100));

    if (vars['checkin_map'] == null) return throw 'map is null';

    return {'map': vars['checkin_map']!, 'loc': getLoc.detail.title};
  }

  void onEdit() async {
    if (details[DispensationVars.status] != 'PENDING') return;
    if (dateInterval != null) dateInterval!.cancel();
    await Get.toNamed(RouteKeys().dispensationEdit.replaceAll(':id', id ?? ''));
    // runInterval();
  }

  void onOpenCancelFormBottomSheet() {
    final kDesc = DispensationVars.cancellationReason;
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
    final kDesc = DispensationVars.cancellationReason;
    closeKeyboard();
    Logger().info('form data: ${formHelpers.formData}');
    if (!formHelpers.isValidateValid()) return;
    Logger().info('form is valid');

    loadingCancel.value = true;
    Get.back();

    try {
      final fetch = await gql.run(
        RDispensationQuery.cancelReq,
        loadingKey: LoadingKeys.global,
        showError: false,
        isMutate: true,
        variables: {
          'input': {
            'dispensationRequestID': id,
            kDesc: formHelpers.getTextController(kDesc).text,
          }
        },
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      if (fetch['__typename'] != 'DispensationRequest') {
        Get.offNamed(RouteKeys().errorNotFound);
        return;
      }

      if (dataC.listCategory.value ==
          DataListWithDateAndCategoryFilterVars.statusRowCancel) {
        dataC.listCategory.value =
            DataListWithDateAndCategoryFilterVars.statusRowAll;
      }

      await Future.delayed(const Duration(milliseconds: 150));
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowCancel;

      dialogC.add(const DialogMessageModel(
        title: 'Pembatalan Berhasil',
        message: 'Pengajuan Dispensasi berhasil dibatalkan',
        typeMsg: DialogMessageType.success,
      ));

      await getDetails();
    } catch (err) {
      if (GetKeys.checkError(err)) return;

      String defaultMsg =
          'Pembatalan Dispensasi Anda gagal. Silakan coba lagi.';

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
}
