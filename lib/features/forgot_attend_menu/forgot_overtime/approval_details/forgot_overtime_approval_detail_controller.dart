import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';

import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_forgot_overtime_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_form_textarea.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/data/forgot_overtime_data_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

enum ForgotOvertimeApprovalStatus { approved, rejected }

class ForgotOvertimeApprovalDetailController extends GetxController {
  final loading = true.obs;
  final isConfirmed = false.obs;
  final isApproveable = false.obs;

  final dataC = Get.find<ForgotOvertimeDataController>();

  final formHelpers = FormHelpers(formData: {
    ForgotOvertimeVars.description: TextEditingController().obs,
  });

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final details = <String, dynamic>{}.obs;
  final forgotOvertimeDetails = <String, dynamic>{}.obs;
  final approvalDetails = [].obs;
  final employeeDetails = <String, dynamic>{}.obs;

  final canCheckInCheckOut = false.obs;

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
        await gql.run(RForgotOvertimeQuery.approvalOne, variables: {'id': id});

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'ForgotAttendanceOvertimeApproval') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }
    forgotOvertimeDetails.value =
        fetch['forgotAttendanceOvertimeRequest'] ?? {};

    approvalDetails.value = forgotOvertimeDetails['approvals'] ?? [];
    final approveIndex =
        approvalDetails.indexWhere((e) => e['id']?.toString() == id);

    isApproveable.value = approvalDetails.length == 1 &&
        (approveIndex == 0 ||
            approvalDetails[approveIndex - 1]['status'] == 'APPROVED') &&
        approvalDetails[approveIndex]['status'] == 'PENDING';

    details.value = fetch;

    employeeDetails.value =
        (fetch['forgotAttendanceOvertimeRequest'] ?? {})['employee'] ?? {};

    if (fetch['status'] is String) {
      isConfirmed.value = fetch['status'] !=
          DataListWithDateAndCategoryFilterVars.getStatusQuery(
              DataListWithDateAndCategoryFilterVars.statusRowPending);
    }

    if (withLoading) loading.value = false;
  }

  void onOpenForm(ForgotOvertimeApprovalStatus status) {
    formHelpers.reset();
    Get.bottomSheet(
      BottomSheetFormTextArea(
        labelReason: status == ForgotOvertimeApprovalStatus.approved
            ? 'Disetujui'
            : 'Ditolak',
        onSubmit: () => onSubmit(status),
        controller:
            formHelpers.getTextController(ForgotOvertimeVars.description),
        name: ForgotOvertimeVars.description,
        formHelpers: formHelpers,
      ),
      isScrollControlled: true,
    );
  }

  void onSubmit(ForgotOvertimeApprovalStatus status) async {
    if (!formHelpers.isValidateValid()) return;
    closeKeyboard();

    if (dateInterval != null) dateInterval!.cancel();

    final String id = Get.parameters['id'] ?? '';

    final String setStatus = status == ForgotOvertimeApprovalStatus.approved
        ? DataListWithDateAndCategoryFilterVars.statusRowApprove
        : DataListWithDateAndCategoryFilterVars.statusRowReject;

    final vars = {
      "input": {
        "forgotAttendanceOvertimeApprovalId": int.parse(id),
        "status":
            DataListWithDateAndCategoryFilterVars.getStatusQuery(setStatus),
        "comment":
            formHelpers.formData[ForgotOvertimeVars.description].value.text ??
                '-',
      }
    };

    Get.back();
    await Future.delayed(const Duration(milliseconds: 250));

    // // fetch create switch shift
    final fetch = await gql.run(
      RForgotOvertimeQuery.approve,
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
      title: 'Berhasil Konfirmasi Kehadiran',
      message: 'Pengajuan lupa absensi karyawan berhasil dikonfirmasi.',
      typeMsg: DialogMessageType.success,
    ));
  }
}
