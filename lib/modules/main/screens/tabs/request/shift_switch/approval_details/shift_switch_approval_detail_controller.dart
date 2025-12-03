import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';

import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_switch_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_form_textarea.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/shift_switch_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

enum ShiftSwitchApprovalStatus { approved, rejected }

class ShiftSwitchApprovalDetailController extends GetxController {
  final loading = true.obs;
  final isConfirmed = false.obs;
  final isApproveable = false.obs;

  final dataC = Get.find<ShiftSwitchDataController>();

  final formHelpers = FormHelpers(formData: {
    ShiftSwitchVars.comment: TextEditingController().obs,
  });

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final details = <String, dynamic>{}.obs;
  final shiftSwitchDetails = <String, dynamic>{}.obs;
  final approvalDetails = [].obs;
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

    final fetch = await gql.run(
      RShiftSwitchQuery.approvalOne,
      variables: {'id': id},
      showQuery: true,
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'ShiftChangeApproval') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    Logger().info(fetch);

    approvalDetails.value = [];
    details.value = fetch;
    shiftSwitchDetails.value = fetch['shiftChange'] ?? {};
    employeeDetails.value =
        (fetch['shiftChange'] ?? {})['pegawaiPemohon'] ?? {};

    approvalDetails.value = shiftSwitchDetails['approvals'] ?? [];
    final approveIndex =
        approvalDetails.indexWhere((e) => e['id']?.toString() == id);

    isApproveable.value = approvalDetails.length == 1 &&
        (approveIndex == 0 ||
            approvalDetails[approveIndex - 1]['status'] == 'APPROVED') &&
        approvalDetails[approveIndex]['status'] == 'PENDING';

    if (fetch['status'] is String) {
      isConfirmed.value = shiftSwitchDetails['status'] !=
          DataListWithDateAndCategoryFilterVars.getStatusQuery(
              DataListWithDateAndCategoryFilterVars.statusRowPending);
    }

    if (withLoading) loading.value = false;
  }

  void onOpenForm(ShiftSwitchApprovalStatus status) {
    formHelpers.reset();
    final kDesc = ShiftSwitchVars.comment;

    Get.bottomSheet(
      BottomSheetFormTextArea(
        labelReason: status == ShiftSwitchApprovalStatus.approved
            ? 'Disetujui'
            : 'Ditolak',
        onSubmit: () => onSubmit(status),
        controller: formHelpers.getTextController(kDesc),
        name: kDesc,
        formHelpers: formHelpers,
      ),
      isScrollControlled: true,
    );
  }

  void onSubmit(ShiftSwitchApprovalStatus status) async {
    if (!formHelpers.isValidateValid()) return;
    closeKeyboard();

    if (dateInterval != null) dateInterval!.cancel();

    final String id = Get.parameters['id'] ?? '';

    final String setStatus = status == ShiftSwitchApprovalStatus.approved
        ? DataListWithDateAndCategoryFilterVars.statusRowApprove
        : DataListWithDateAndCategoryFilterVars.statusRowReject;

    final vars = {
      "input": {
        "shiftChangeApprovalId": int.parse(id),
        "status":
            DataListWithDateAndCategoryFilterVars.getStatusQuery(setStatus),
        "comment":
            formHelpers.formData[ShiftSwitchVars.comment].value.text ?? '-',
      }
    };

    Get.back();
    await Future.delayed(const Duration(milliseconds: 250));

    // // fetch create switch shift
    final fetch = await gql.run(
      RShiftSwitchQuery.approve,
      isMutate: true,
      variables: vars,
      loadingKey: LoadingKeys.global,
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    await Future.delayed(const Duration(milliseconds: 250));

    dataC.listCategory.value = setStatus;

    Get.back();

    await Future.delayed(const Duration(milliseconds: 150));

    dialogC.add(const DialogMessageModel(
      title: 'Berhasil Konfirmasi Tukar Shift',
      message: 'Tukar Shift karyawan berhasil dikonfirmasi.',
      typeMsg: DialogMessageType.success,
    ));
  }
}
