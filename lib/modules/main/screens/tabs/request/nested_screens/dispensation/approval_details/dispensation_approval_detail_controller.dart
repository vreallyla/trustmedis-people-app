import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';

import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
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
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

enum DispensationApprovalStatus { approved, rejected }

class DispensationApprovalDetailController extends GetxController {
  final loading = true.obs;
  final isConfirmed = false.obs;
  final isApproveable = false.obs;

  final dataC = Get.find<DispensationDataController>();

  final formHelpers = FormHelpers(formData: {
    DispensationVars.description: TextEditingController().obs,
  });

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final details = <String, dynamic>{}.obs;
  // ignore: non_constant_identifier_names
  final DispensationDetails = <String, dynamic>{}.obs;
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

    final fetch = await gql.run(
      RDispensationQuery.approvalOne,
      variables: {'id': id},
      showQuery: true,
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'DispensationApproval') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    Logger().info(fetch);

    DispensationDetails.value = fetch['dispensationRequest'] ?? {};

    approvalDetails.value = DispensationDetails['approvals'] ?? [];
    final approveIndex =
        approvalDetails.indexWhere((e) => e['id']?.toString() == id);

    isApproveable.value = approvalDetails.length == 1 &&
        (approveIndex == 0 ||
            approvalDetails[approveIndex - 1]['status'] == 'APPROVED') &&
        approvalDetails[approveIndex]['status'] == 'PENDING';

    details.value = fetch;
    employeeDetails.value =
        (fetch['dispensationRequest'] ?? {})['employee'] ?? {};

    if (fetch['status'] is String) {
      isConfirmed.value = fetch['status'] !=
          DataListWithDateAndCategoryFilterVars.getStatusQuery(
              DataListWithDateAndCategoryFilterVars.statusRowPending);
    }

    if (withLoading) loading.value = false;
  }

  void onSubmit(DispensationApprovalStatus status) async {
    if (!formHelpers.isValidateValid()) return;
    closeKeyboard();

    if (dateInterval != null) dateInterval!.cancel();

    final String id = Get.parameters['id'] ?? '';

    final String setStatus = status == DispensationApprovalStatus.approved
        ? DataListWithDateAndCategoryFilterVars.statusRowApprove
        : DataListWithDateAndCategoryFilterVars.statusRowReject;

    final vars = {
      "input": {
        "dispensationApprovalId": int.parse(id),
        "status":
            DataListWithDateAndCategoryFilterVars.getStatusQuery(setStatus),
        "comment":
            formHelpers.formData[DispensationVars.description].value.text ??
                '-',
      }
    };

    Get.back();
    await Future.delayed(const Duration(milliseconds: 250));

    // // fetch create switch shift
    final fetch = await gql.run(
      RDispensationQuery.approve,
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
      title: 'Berhasil Konfirmasi Dispensasi',
      message: 'Pengajuan dispensasi karyawan berhasil dikonfirmasi.',
      typeMsg: DialogMessageType.success,
    ));
  }

  void onOpenForm(DispensationApprovalStatus status) {
    formHelpers.reset();

    Get.bottomSheet(
      BottomSheetFormTextArea(
        labelReason: status == DispensationApprovalStatus.approved
            ? 'Disetujui'
            : 'Ditolak',
        onSubmit: () => onSubmit(status),
        controller: formHelpers.getTextController(DispensationVars.description),
        name: DispensationVars.description,
        formHelpers: formHelpers,
      ),
      isScrollControlled: true,
    );
  }
}
