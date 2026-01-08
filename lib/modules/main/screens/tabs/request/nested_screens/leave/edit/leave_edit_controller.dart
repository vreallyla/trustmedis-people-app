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
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/req_details/leave_req_detail_controller.dart';

class LeaveEditController extends GetxController {
  final authC = Get.find<AuthCredentialController>();
  final String? id = Get.parameters['id'];

  final dataC = Get.find<LeaveDataController>();
  final dialogC = Get.find<DialogMessageConttroler>();
  final detailC = Get.find<LeaveReqDetailController>();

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
  late Worker _everDetailChanges;

  @override
  void onInit() {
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

    _everDetailChanges = ever(detailC.details, (val) async {
      final Map leave = val['leave'] ?? {};
      final Map file = val['file'] ?? {};

// SET DESC
      formHelpers.getTextController(LeaveVars.description).text =
          detailC.details[LeaveVars.description] ?? '';

// SET LEAVE TYPE
      formHelpers.getComboBoxValues(LeaveVars.leaveId).value = [
        ComboBoxModel(
            value: leave['id'].toString(), label: leave['name'].toString())
      ];

      // SET DATE START
      formHelpers.getDateValues(LeaveVars.startDate).value =
          detailC.details[LeaveVars.startDate] != null
              ? DateTime.parse(detailC.details[LeaveVars.startDate])
              : null;

      // SET DATE END
      formHelpers.getDateValues(LeaveVars.endDate).value =
          detailC.details[LeaveVars.endDate] != null
              ? DateTime.parse(detailC.details[LeaveVars.endDate])
              : null;

      if (file['id'] != null) {
        formHelpers.getFileValues(LeaveVars.fileId).value = [
          InputFilesModel(
              label: "${file['originalName']}.${file['extension']}",
              value: file['id'].toString(),
              url: file['pathUrl']),
        ];
      }
    });
  }

  @override
  void onReady() {
    userInfo();
    detailC.getDetails(withLoading: true);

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
    _everDetailChanges.dispose();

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
        text:
            '${fetch['requestDays'] is! int ? 0 : fetch['requestDays']} Hari');
  }

  Future<void> setBalances() async {
    final leaveId = formHelpers
        .getValues(toIntKeys: [LeaveVars.leaveId])[LeaveVars.leaveId] as int;

    final int employeeId = authC.vars.value.employeeId ?? 0;

    final fetch = await gql.run(
      RLeaveQuery.typeDetails,
      showQuery: true,
      loadingKey: LoadingKeys.global,
      variables: {
        'id': leaveId,
        'employeeId': employeeId,
        'period': dateParseToYmd(DateTime.now()),
      },
    );

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'MasterLeave') return;

    await Future.delayed(const Duration(milliseconds: 250));

    if (fetch['balance'] == 0) {
      leaveBalance.value = -1;
    } else if (fetch['employeeBalances'] is List &&
        fetch['employeeBalances'].isNotEmpty) {
      leaveBalance.value = fetch['employeeBalances'][0]['finalBalance'] ?? 0;
    } else {
      leaveBalance.value = 0;
    }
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
      "id": id,
      "update": {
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
        RLeaveQuery.update,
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

      detailC.getDetails(
        withLoading: true,
      );

      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
        title: 'Update Cuti Berhasil',
        message:
            'Pengajuan Cuti Anda berhasil diperbaruhi. Anda dapat melihat status cuti.',
        typeMsg: DialogMessageType.success,
      ));
    } catch (err) {
      isSubmitData.value = false;

      if (GetKeys.checkError(err)) return;

      String defaultMsg =
          'Pembaruan Pengajuan Cuti Anda gagal. Silakan coba lagi.';

      dialogC.add(DialogMessageModel(
        message: err is Map ? err['message'] ?? defaultMsg : defaultMsg,
        title: 'Update Cuti Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
    }
  }
}
