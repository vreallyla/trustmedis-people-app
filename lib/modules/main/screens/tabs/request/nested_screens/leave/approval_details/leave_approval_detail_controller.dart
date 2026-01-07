import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';

import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_employee_query.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_form_textarea.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/leave_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

enum LeaveApprovalStatus { approved, rejected }

class LeaveApprovalDetailController extends GetxController {
  final loading = true.obs;
  final isConfirmed = false.obs;
  final isApproveable = false.obs;

  final dataC = Get.find<LeaveDataController>();

  final formHelpers = FormHelpers(formData: {
    LeaveVars.description: TextEditingController().obs,
    LeaveVars.employeeId: <ComboBoxModel>[].obs,
    LeaveVars.leaveApprovalId: TextEditingController().obs,
    LeaveVars.comment: TextEditingController().obs,
  });

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final details = <String, dynamic>{}.obs;
  // ignore: non_constant_identifier_names
  final LeaveDetails = <String, dynamic>{}.obs;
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
    // Logger().info('onClose');
    // formHelpers.dispose();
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

    try {
      final fetch = await gql.run(
        RLeaveQuery.approvalOne,
        variables: {'id': id},
        showQuery: true,
        showError: false,
      );

      if (fetch is! Map ||
          fetch == null ||
          fetch.keys.isEmpty ||
          fetch['__typename'] != 'LeaveApproval') {
        Get.offNamed(RouteKeys().errorNotFound);
        return;
      }

      Logger().info(fetch);
      LeaveDetails.value = fetch['leaveRequest'] ?? {};

      approvalDetails.value = LeaveDetails['approvals'] ?? [];
      final approveIndex =
          approvalDetails.indexWhere((e) => e['id']?.toString() == id);

      isApproveable.value = approvalDetails.isNotEmpty &&
          (approveIndex == 0 ||
              approvalDetails[approveIndex - 1]['status'] == 'APPROVED') &&
          approvalDetails[approveIndex]['status'] == 'PENDING';

      details.value = fetch;
      employeeDetails.value = (fetch['leaveRequest'] ?? {})['employee'] ?? {};

      if (fetch['status'] is String) {
        isConfirmed.value = fetch['status'] !=
            DataListWithDateAndCategoryFilterVars.getStatusQuery(
                DataListWithDateAndCategoryFilterVars.statusRowPending);
      }

      if (withLoading) loading.value = false;
    } catch (e) {
      loading.value = false;
      Get.offNamed(RouteKeys().errorNotFound);
    }
  }

  void onOpenForm(LeaveApprovalStatus status) async {
    formHelpers.formData[LeaveVars.comment].value.text = '';

    Get.bottomSheet(
      BottomSheetFormTextArea(
        labelReason:
            status == LeaveApprovalStatus.approved ? 'Disetujui' : 'Ditolak',
        onSubmit: () => onSubmit(status),
        controller: formHelpers.getTextController(LeaveVars.comment),
        name: LeaveVars.comment,
        formHelpers: formHelpers,
      ),
      isScrollControlled: true,
    );
  }

  void onSubmit(LeaveApprovalStatus status) async {
    if (!formHelpers.isValidateValid()) {
      Logger().error({
        formHelpers.validateC.getValidate(formHelpers.getParentValidateKey()),
        'pk'
      });
      return;
    }
    closeKeyboard();

    if (dateInterval != null) dateInterval!.cancel();

    final String id = Get.parameters['id'] ?? '';

    final String setStatus = status == LeaveApprovalStatus.approved
        ? DataListWithDateAndCategoryFilterVars.statusRowApprove
        : DataListWithDateAndCategoryFilterVars.statusRowReject;

    final employeIds = formHelpers.getValues()[LeaveVars.employeeId];

    final vars = {
      "input": {
        "leaveApprovalId": int.parse(id),
        "status":
            DataListWithDateAndCategoryFilterVars.getStatusQuery(setStatus),
        "comment":
            formHelpers.formData[LeaveVars.description].value.text ?? '-',
        "responsibleEmployeeId": employeIds != null && employeIds.isNotEmpty
            ? int.parse(employeIds.toString())
            : null,
      }
    };

    Get.back();
    await Future.delayed(const Duration(milliseconds: 250));

    // // fetch create switch shift
    final fetch = await gql.run(
      RLeaveQuery.approve,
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
      title: 'Berhasil Konfirmasi Cuti',
      message: 'Pengajuan Cuti karyawan berhasil dikonfirmasi.',
      typeMsg: DialogMessageType.success,
    ));
  }

  Future<List> fetchEmployees(String q) async {
    final user = await gql.run(MEmployeeQuery.details,
        useToken: true,
        isMutate: false,
        variables: {'id': int.parse(LeaveDetails['employeeId'].toString())});

    Map<String, dynamic> employee = user is Map && user != null ? user : {};

    final fetch = await gql.run(
      MEmployeeQuery.opts,
      isMutate: false,
      showQuery: true,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          'and': [
            {
              "pegawaiNama": {"iLike": "%$q%"},
              "pegawaiAktif": {"eq": "y"}
            },
            {
              'and': [
                {
                  'pegawaiDivisiId': {
                    'eq': employee['pegawaiDivisiId'] != null
                        ? int.parse(employee['pegawaiDivisiId'].toString())
                        : null
                  },
                },
                {
                  'pegawaiSubDivisiId': {
                    'eq': employee['pegawaiSubDivisiId'] != null
                        ? int.parse(employee['pegawaiSubDivisiId'].toString())
                        : null
                  },
                }
              ]
            }
          ]
        }
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }
}
