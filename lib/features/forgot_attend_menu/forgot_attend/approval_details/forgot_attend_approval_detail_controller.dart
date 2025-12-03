import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';

import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_forgot_attend_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_form_textarea.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/data/forgot_attend_data_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

enum ForgotAttendApprovalStatus { approved, rejected }

class ForgotAttendApprovalDetailController extends GetxController {
  final loading = true.obs;
  final isConfirmed = false.obs;
  final isApproveable = false.obs;

  final dataC = Get.find<ForgotAttendDataController>();

  final formHelpers = FormHelpers(formData: {
    ForgotAttendVars.description: TextEditingController().obs,
  });

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final details = <String, dynamic>{}.obs;
  final forgotAttendDetails = <String, dynamic>{}.obs;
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
        await gql.run(RForgotAttendQuery.approvalOne, variables: {'id': id});

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'ForgotAttendanceApproval') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    Logger().info(fetch);
    forgotAttendDetails.value = fetch['forgotAttendanceRequest'] ?? {};

    approvalDetails.value = forgotAttendDetails['approvals'] ?? [];
    final approveIndex =
        approvalDetails.indexWhere((e) => e['id']?.toString() == id);
    
    isApproveable.value = approvalDetails.length == 1 &&
        (approveIndex == 0 ||
            approvalDetails[approveIndex - 1]['status'] == 'APPROVED') &&
        approvalDetails[approveIndex]['status'] == 'PENDING';

    details.value = fetch;
    employeeDetails.value =
        (fetch['forgotAttendanceRequest'] ?? {})['employee'] ?? {};

    if (fetch['status'] is String) {
      isConfirmed.value = fetch['status'] !=
          DataListWithDateAndCategoryFilterVars.getStatusQuery(
              DataListWithDateAndCategoryFilterVars.statusRowPending);
    }

    if (withLoading) loading.value = false;
  }

  void onOpenForm(ForgotAttendApprovalStatus status) {
    formHelpers.reset();
    Get.bottomSheet(
      BottomSheetFormTextArea(
        labelReason: status == ForgotAttendApprovalStatus.approved
            ? 'Disetujui'
            : 'Ditolak',
        onSubmit: () => onSubmit(status),
        controller: formHelpers.getTextController(ForgotAttendVars.description),
        name: ForgotAttendVars.description,
        formHelpers: formHelpers,
      ),
      isScrollControlled: true,
    );
  }

  void onSubmit(ForgotAttendApprovalStatus status) async {
    if (!formHelpers.isValidateValid()) return;
    closeKeyboard();

    if (dateInterval != null) dateInterval!.cancel();

    final String id = Get.parameters['id'] ?? '';

    final String setStatus = status == ForgotAttendApprovalStatus.approved
        ? DataListWithDateAndCategoryFilterVars.statusRowApprove
        : DataListWithDateAndCategoryFilterVars.statusRowReject;

    final vars = {
      "input": {
        "forgotAttendanceApprovalId": int.parse(id),
        "status":
            DataListWithDateAndCategoryFilterVars.getStatusQuery(setStatus),
        "comment":
            formHelpers.formData[ForgotAttendVars.description].value.text ??
                '-',
      }
    };

    Get.back();
    await Future.delayed(const Duration(milliseconds: 250));

    // // fetch create switch shift
    final fetch = await gql.run(
      RForgotAttendQuery.approve,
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
