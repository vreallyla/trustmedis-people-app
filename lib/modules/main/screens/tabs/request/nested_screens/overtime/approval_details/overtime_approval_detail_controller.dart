import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';

import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_overtime_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/approval_details/widgets/overtime_approval_form_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

enum OvertimeApprovalStatus { approved, rejected }

class OvertimeApprovalDetailController extends GetxController {
  final loading = true.obs;
  final isConfirmed = false.obs;

  final dataC = Get.find<OvertimeDataController>();

  final formHelpers = FormHelpers(formData: {
    OvertimeVars.description: TextEditingController().obs,
  });

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final details = <String, dynamic>{}.obs;
  final overtimeDetails = <String, dynamic>{}.obs;
  final approvalDetails = [].obs;
  final employeeDetails = <String, dynamic>{}.obs;

  final canCheckInCheckOut = false.obs;

  // Timer for interval date & time
  Timer? dateInterval;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    getDetails();
    runInterval();
    super.onReady();
  }

  @override
  onClose() {
    if (dateInterval != null) dateInterval!.cancel();
    formHelpers.dispose();
    super.onClose();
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
        await gql.run(ROvertimeQuery.reqDetail, variables: {'id': id});

    if (fetch == null || fetch['__typename'] != 'OvertimeRequest') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    approvalDetails.value = (fetch['approvals'] ?? []).toList();
    details.value = fetch;
    overtimeDetails.value = fetch['overtime'] ?? {};
    employeeDetails.value = fetch['employee'] ?? {};

    if (fetch['status'] is String) {
      isConfirmed.value = fetch['status'] !=
          DataListWithDateAndCategoryFilterVars.getStatusQuery(
              DataListWithDateAndCategoryFilterVars.statusRowPending);
    }

    if (withLoading) loading.value = false;
  }

  void onOpenForm(OvertimeApprovalStatus status) {
    formHelpers.reset();
    Get.bottomSheet(
      OvertimeApprovalDetailFormBottomSheet(status: status),
      isScrollControlled: true,
    );
  }

  void onSubmit(OvertimeApprovalStatus status) async {
    if (!formHelpers.isValidateValid()) return;
    closeKeyboard();

    if (dateInterval != null) dateInterval!.cancel();

    final String id = Get.parameters['approvalId'] ?? '';

    final String setStatus = status == OvertimeApprovalStatus.approved
        ? DataListWithDateAndCategoryFilterVars.statusRowApprove
        : DataListWithDateAndCategoryFilterVars.statusRowReject;

    final vars = {
      "input": {
        "overtimeApprovalId": int.parse(id),
        "status":
            DataListWithDateAndCategoryFilterVars.getStatusQuery(setStatus),
        "comment":
            formHelpers.formData[OvertimeVars.description].value.text ?? '-',
      }
    };

    loading.value = true;
    Get.back();
    await Future.delayed(const Duration(milliseconds: 250));

    // // fetch create switch shift
    final fetch = await gql.run(
      ROvertimeQuery.approvalAsign,
      isMutate: true,
      variables: vars,
      loadingKey: LoadingKeys.global,
    );

    if (fetch == null) return;

    await Future.delayed(const Duration(milliseconds: 250));

    dataC.listCategory.value = setStatus;
    dataC.switchReloadData.value = !dataC.switchReloadData.value;
    loading.value = false;

    Get.back();

    await Future.delayed(const Duration(milliseconds: 150));

    dialogC.add(const DialogMessageModel(
      message: 'Berhasil Konfirmasi Lembur',
      title: 'Pengajuan lembur karyawan berhasil dikonfirmasi.',
      typeMsg: DialogMessageType.success,
    ));
  }
}
