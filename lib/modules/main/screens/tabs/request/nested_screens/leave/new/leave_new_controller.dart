import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query.dart';

import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/files/input_files_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/leave_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

class LeaveNewController extends GetxController {
  final authC = Get.find<AuthCredentialController>();

  final dataC = Get.find<LeaveDataController>();
  final dialogC = Get.find<DialogMessageConttroler>();

  final gql = GraphQLHelper();

  final leaveBalance = 0.obs;
  final limitBackDate = 0.obs;

  final formHelpers = FormHelpers(formData: {
    LeaveVars.employeeCode: TextEditingController().obs,
    LeaveVars.employeeName: TextEditingController().obs,
    LeaveVars.divisionName: TextEditingController().obs,
    LeaveVars.subDivisionName: TextEditingController().obs,
    LeaveVars.leaveId: <ComboBoxModel>[].obs,
    LeaveVars.startDate: (null as DateTime?).obs,
    LeaveVars.endDate: (null as DateTime?).obs,
    LeaveVars.description: TextEditingController().obs,
    LeaveVars.countDate: TextEditingController().obs,
    LeaveVars.fileId: <InputFilesModel>[].obs,
  });

  final isLoadDataPending = true.obs;
  final isSubmitData = false.obs;

  late Worker _everStartDate;
  late Worker _everEndDate;
  late Worker _everLeaveTypeChanges;

  @override
  void onInit() {
    userInfo();

    super.onInit();

    _everStartDate = ever(formHelpers.formData[LeaveVars.startDate], (_) {
      if (checkDateInputInvalid()) {
        formHelpers.formData[LeaveVars.endDate].value = null;
      }
    });

    _everEndDate = ever(formHelpers.formData[LeaveVars.endDate], (_) {
      if (checkDateInputInvalid()) {
        formHelpers.formData[LeaveVars.startDate].value = null;
      }
    });
    _everLeaveTypeChanges =
        ever(formHelpers.formData[LeaveVars.leaveId], (val) {
      if (val is List && val.isNotEmpty) {
        final startDate = formHelpers.getDateValues(LeaveVars.startDate).value;
        limitBackDate.value = int.parse(
            (((val as List<ComboBoxModel>)[0].others ??
                        {})['backdateLimitation'] ??
                    0)
                .toString());

        if (startDate != null &&
            startDate.isBefore(dateAddTime(
              from: DateTime.now(),
              days: limitBackDate.value > 0 ? -limitBackDate.value : 0,
            ))) {
          formHelpers.formData[LeaveVars.startDate].value = null;
        }
        setBalances();
      }
    });
  }

  @override
  void onReady() {
    formHelpers.reset();
    formHelpers.formData[LeaveVars.countDate].value =
        TextEditingController(text: '0 Hari');
    super.onReady();
  }

  @override
  void onClose() {
    Logger().error(authC.vars.value.token);
    _everStartDate.dispose();
    _everEndDate.dispose();
    _everLeaveTypeChanges.dispose();
    formHelpers.reset();

    super.onClose();
  }

  Future<void> setCountReqDays() async {
    final int employeeId = authC.vars.value.employeeId ?? 0;

    final values = formHelpers.getValues();

    final fetch = await gql.run(
      RLeaveQuery.countReqDays,
      showQuery: true,
      loadingKey: LoadingKeys.global,
      variables: {
        "input": {
          "startDate": values[LeaveVars.startDate],
          "endDate": values[LeaveVars.endDate],
          'employeeID': employeeId,
        }
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;
    if (fetch['__typename'] != 'TotalDaysLeave') return;

    formHelpers.formData[LeaveVars.countDate].value = TextEditingController(
        text: '${fetch['totalDays'] is! int ? 0 : fetch['totalDays']} Hari');
  }

  void setBalances() {
    final leaveId = formHelpers.getValues()[LeaveVars.leaveId].toString();

    if (leaveId.trim().isEmpty) return;

    final int employeeId = authC.vars.value.employeeId ?? 0;

    Future.delayed(const Duration(milliseconds: 250), () async {
      final fetch = await gql.run(
        RLeaveQuery.typeDetails,
        showQuery: true,
        loadingKey: LoadingKeys.global,
        variables: {
          'id': int.parse(leaveId),
          'employeeId': employeeId,
          'period': dateParseToYmd(DateTime.now()),
        },
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      if (fetch['__typename'] != 'MasterLeave') return;

      Future.delayed(const Duration(milliseconds: 250));

      if (fetch['balance'] == 0) {
        leaveBalance.value = -1;
      } else if (fetch['employeeBalances'] is List &&
          fetch['employeeBalances'].isNotEmpty) {
        leaveBalance.value = fetch['employeeBalances'][0]['finalBalance'] ?? 0;
      } else {
        leaveBalance.value = 0;
      }
    });
  }

  bool checkDateInputInvalid() {
    final startDate = formHelpers.formData[LeaveVars.startDate].value;
    final endDate = formHelpers.formData[LeaveVars.endDate].value;

    DateTime? firstDate = startDate != null
        ? DateTime(startDate.year, startDate.month, startDate.day)
        : null;

    DateTime? secondDate = endDate != null
        ? DateTime(endDate.year, endDate.month, endDate.day)
        : null;

    bool resp = (firstDate != null &&
        secondDate != null &&
        firstDate.isAfter(secondDate));

    Future.delayed(const Duration(milliseconds: 250), () {
      if (!resp && startDate != null && endDate != null) {
        setCountReqDays();
      } else {
        formHelpers.formData[LeaveVars.countDate].value =
            TextEditingController(text: '0 Hari');
      }
    });

    return resp;
  }

  void userInfo() async {
    isLoadDataPending.value = true;

    final fetch = await gql.run(
      AuthQuery.check,
    );
    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'User') return;

    formHelpers.getTextController(LeaveVars.employeeCode).text =
        fetch['pegawai']['pegawaiNomor'];
    formHelpers.getTextController(LeaveVars.employeeName).text =
        fetch['pegawai']['pegawaiNama'];
    formHelpers.getTextController(LeaveVars.divisionName).text =
        fetch['pegawai']['divisi']?['name'] ?? '-';
    formHelpers.getTextController(LeaveVars.subDivisionName).text =
        fetch['pegawai']?['subDivisi']?['name'] ?? '-';

    isLoadDataPending.value = false;
  }

  Future<List> fetchLeaveTypes(String q) async {
    final fetch = await gql.run(
      RLeaveQuery.typeOpts,
      isMutate: false,
      variables: {
        'paging': {"limit": 50},
        'filter': {
          "name": {"like": "%$q%"},
          "isActive": {"is": true}
        }
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return [];

    return (fetch['nodes'] ?? []).toList();
  }

  void onSubmit() async {
    if (!formHelpers.isValidateValid()) return;

    final countDate = int.parse(
        formHelpers.getValues()[LeaveVars.countDate] is String
            ? formHelpers.getValues()[LeaveVars.countDate].split(" ")[0]
            : 0);

    if (leaveBalance.value >= 0 && countDate > leaveBalance.value) {
      dialogC.add(DialogMessageModel(
        message: 'Pengajuan cuti Anda melebihi saldo Cuti Anda.',
        title: 'Pengajuan Cuti Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
      return;
    }

    final kLeaveId = LeaveVars.leaveId;
    final kStartDate = LeaveVars.startDate;
    final kEndDate = LeaveVars.endDate;
    final kDesc = LeaveVars.description;
    final kfileId = LeaveVars.fileId;

    final Map<String, dynamic> values = formHelpers.getValues();

    final Map<String, dynamic> vars = {
      "input": {
        kLeaveId: int.parse(values[kLeaveId]),
        kStartDate: values[kStartDate],
        kEndDate: values[kEndDate],
        kDesc: values[kDesc],
        kfileId: (values[kfileId] ?? []).length == 0
            ? null
            : int.parse(values[kfileId][0].toString()),
      }
    };

    try {
      closeKeyboard();
      isSubmitData.value = true;
      await Future.delayed(const Duration(milliseconds: 250));
      // // fetch create switch shift
      final fetch = await gql.run(
        RLeaveQuery.create,
        isMutate: true,
        variables: vars,
        showError: false,
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      isSubmitData.value = false;

      dataC.groupMonthYear.value = DateTime.now();
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowPending;

      await Future.delayed(const Duration(milliseconds: 150));
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowAll;

      await Future.delayed(const Duration(milliseconds: 250));

      Get.back();

      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
        title: 'Pengajuan Cuti Berhasil',
        message:
            'Pengajuan cuti Anda berhasil. Anda dapat melihat status cuti.',
        typeMsg: DialogMessageType.success,
      ));
    } catch (err) {
      isSubmitData.value = false;

      if (GetKeys.checkError(err)) return;

      String defaultMsg = 'Pengajuan cuti Anda gagal. Silakan coba lagi.';

      dialogC.add(DialogMessageModel(
        message: err is Map ? err['message'] ?? defaultMsg : defaultMsg,
        title: 'Pengajuan Cuti Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
    }
  }
}
