import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_dispensation_query.dart';

import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/data/dispensation_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';

class DispensationNewController extends GetxController {
  final authC = Get.find<AuthCredentialController>();

  final dataC = Get.find<DispensationDataController>();
  final dialogC = Get.find<DialogMessageConttroler>();

  final gql = GraphQLHelper();

  final formHelpers = FormHelpers(formData: {
    DispensationVars.employeeCode: TextEditingController().obs,
    DispensationVars.employeeName: TextEditingController().obs,
    DispensationVars.divisionName: TextEditingController().obs,
    DispensationVars.subDivisionName: TextEditingController().obs,
    DispensationVars.dispensationId: <ComboBoxModel>[].obs,
    DispensationVars.startDate: (null as DateTime?).obs,
    DispensationVars.endDate: (null as DateTime?).obs,
    DispensationVars.date: (null as DateTime?).obs,
    DispensationVars.endHour: (null as TimeOfDay?).obs,
    DispensationVars.startHour: (null as TimeOfDay?).obs,
    DispensationVars.description: TextEditingController().obs,
    DispensationVars.countHour: TextEditingController().obs,
  });

  final isLoadDataPending = true.obs;
  final isSubmitData = false.obs;
  final isDayType = false.obs;
  final balanceDuration = 0.obs;
  final isInsufficientBalance = false.obs;

  late Worker _everStartTime;
  late Worker _everEndTime;

  late Worker _everStartDate;
  late Worker _everEndDate;
  late Worker _everType;

  @override
  void onInit() {
    userInfo();

    super.onInit();
    balanceDuration.value = 0;

    _everStartDate =
        ever(formHelpers.formData[DispensationVars.startDate], (val) {
      if (val.runtimeType == DateTime &&
          checkDateRangeInvalid(val as DateTime,
              formHelpers.formData[DispensationVars.endDate].value)) {
        formHelpers.formData[DispensationVars.endDate].value = null;
      }
    });
    _everEndDate = ever(formHelpers.formData[DispensationVars.endDate], (val) {
      if (val.runtimeType == DateTime &&
          checkDateRangeInvalid(
              formHelpers.formData[DispensationVars.startDate].value,
              val as DateTime)) {
        formHelpers.formData[DispensationVars.startDate].value = null;
      }
    });

    _everStartTime =
        ever(formHelpers.formData[DispensationVars.startHour], (_) {
      if (checkTimeInputInvalid()) {
        formHelpers.formData[DispensationVars.endHour].value = null;
      }
    });

    _everEndTime = ever(formHelpers.formData[DispensationVars.endHour], (_) {
      if (checkTimeInputInvalid()) {
        formHelpers.formData[DispensationVars.startHour].value = null;
      }
    });

    _everType =
        ever(formHelpers.formData[DispensationVars.dispensationId], (val) {
      if (val is! List<ComboBoxModel> || val.isEmpty || val[0].others is! Map) {
        return;
      }

      final newCond = val[0].others?['type'] == 'Harian';

      Future.delayed(const Duration(milliseconds: 250), () {
        if ((val[0].others?['type'] == 'Harian') &&
            newCond != isDayType.value) {
          formHelpers.formData[DispensationVars.startDate].value = null;
          formHelpers.formData[DispensationVars.endDate].value = null;
          formHelpers.formData[DispensationVars.countHour].value =
              TextEditingController(text: '0 Hari');
        }
        if ((val[0].others?['type'] == 'Jam') && newCond != isDayType.value) {
          isInsufficientBalance.value = false;

          formHelpers.formData[DispensationVars.date].value = null;
          formHelpers.formData[DispensationVars.startHour].value = null;
          formHelpers.formData[DispensationVars.endHour].value = null;
          formHelpers.formData[DispensationVars.countHour].value =
              TextEditingController(text: '0 Jam 0 Menit');
        }
        Logger().info(val[0].others);

        isDayType.value = val[0].others?['type'] == 'Harian';
        balanceDuration.value =
            int.parse(val[0].others?['balance']?.toString() ?? '0');

        formHelpers.removeChildValidateByKey(DispensationVars.countHour);
        isInsufficientBalance.value = false;
      });
    });
  }

  @override
  void onReady() {
    formHelpers.formData[DispensationVars.countHour].value =
        TextEditingController(text: '0 Jam 0 Menit');

    super.onReady();
  }

  @override
  void onClose() {
    Logger().error(authC.vars.value.token);

    _everStartTime.dispose();
    _everEndTime.dispose();
    _everStartDate.dispose();
    _everEndDate.dispose();
    _everType.dispose();
    formHelpers.reset();

    super.onClose();
  }

  bool checkTimeInputInvalid() {
    // isInsufficientBalance.value = false;

    final startTime = formHelpers.formData[DispensationVars.startHour].value;
    final endTime = formHelpers.formData[DispensationVars.endHour].value;

    Future.delayed(const Duration(milliseconds: 250), () {
      if (startTime == null || endTime == null) {
        formHelpers.formData[DispensationVars.countHour].value =
            TextEditingController(text: '0 Jam 0 Menit');
      } else {
        final detailCount = calculateTimeDifference(startTime, endTime);

        Logger().info([
          [
            int.parse(detailCount.split(' ')[0].toString()),
            balanceDuration.value
          ],
          ([
            int.parse(detailCount.split(' ')[0].toString()),
            balanceDuration.value,
            int.parse(detailCount.split(' ')[2].toString()),
            0
          ])
        ]);
        // if (int.parse(detailCount.split(' ')[0].toString()) >
        //         balanceDuration.value ||
        //     (int.parse(detailCount.split(' ')[0].toString()) ==
        //             balanceDuration.value &&
        //         int.parse(detailCount.split(' ')[2].toString()) > 0)) {
        //   isInsufficientBalance.value = true;

        //   formHelpers.setChildValidateByKey(
        //       DispensationVars.countHour, ['*Lama Dispensasi melebihi Saldo']);
        // }
        formHelpers.formData[DispensationVars.countHour].value =
            TextEditingController(text: detailCount);
      }
    });

    final endMinutes =
        endTime is TimeOfDay ? timeOfDayToMinutes(endTime) : null;
    final startMinutes =
        startTime is TimeOfDay ? timeOfDayToMinutes(startTime) : null;

    return (startMinutes != null &&
        endMinutes != null &&
        startMinutes >= endMinutes);
  }

  bool checkDateRangeInvalid(DateTime? startDate, DateTime? endDate) {
    isInsufficientBalance.value = false;

    if (startDate == null || endDate == null) {
      formHelpers.formData[DispensationVars.countHour].value =
          TextEditingController(text: '0 Hari');
      return false;
    }

    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final end = DateTime(endDate.year, endDate.month, endDate.day);

    final response = start.isAfter(end) || checkDifferentMonth(start, end);

    Future.delayed(const Duration(milliseconds: 250), () {
      if (response) {
        formHelpers.formData[DispensationVars.countHour].value =
            TextEditingController(text: '0 Hari');
      } else {
        final diff = end.difference(start).inDays + 1;

        if (balanceDuration.value < diff) {
          isInsufficientBalance.value = true;

          formHelpers.setChildValidateByKey(
              DispensationVars.countHour, ['*Lama Dispensasi melebihi Saldo']);
        }

        formHelpers.formData[DispensationVars.countHour].value =
            TextEditingController(text: '$diff Hari');
      }
    });

    return response;
  }

  void userInfo() async {
    isLoadDataPending.value = true;

    final fetch = await gql.run(
      AuthQuery.check,
    );
    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'User') return;

    formHelpers.getTextController(DispensationVars.employeeCode).text =
        fetch['pegawai']['pegawaiNomor'];
    formHelpers.getTextController(DispensationVars.employeeName).text =
        fetch['pegawai']['pegawaiNama'];
    formHelpers.getTextController(DispensationVars.divisionName).text =
        fetch['pegawai']?['divisi']?['name'] ?? '-';
    formHelpers.getTextController(DispensationVars.subDivisionName).text =
        fetch['pegawai']?['subDivisi']?['name'] ?? '-';

    isLoadDataPending.value = false;
  }

  Future<List> fetchDispensationTypes(String q) async {
    final fetch = await gql.run(
      RDispensationQuery.typeOpts,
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
    if (!formHelpers.isValidateValid(
            exceptName: isDayType.value
                ? [
                    DispensationVars.date,
                    DispensationVars.endHour,
                    DispensationVars.startHour,
                  ]
                : [
                    DispensationVars.endDate,
                    DispensationVars.startDate,
                  ]) ||
        isInsufficientBalance.value) {
      if (isInsufficientBalance.value) {
        formHelpers.setChildValidateByKey(
            DispensationVars.countHour, ['*Lama Dispensasi melebihi Saldo']);
      }
      return;
    }

    final kDispensationId = DispensationVars.dispensationId;
    final kStartDate = DispensationVars.startDate;
    final kEndDate = DispensationVars.endDate;
    final kDate = DispensationVars.date;
    final kEndHour = DispensationVars.endHour;
    final kStartHour = DispensationVars.startHour;
    final kDesc = DispensationVars.description;

    final Map<String, dynamic> values = formHelpers.getValues();

    final Map<String, dynamic> vars = {
      "input": {
        kDispensationId: int.parse(values[kDispensationId]),
        ...(isDayType.value
            ? {
                kStartDate: values[kStartDate],
                kEndDate: values[kEndDate],
              }
            : {
                kDate: values[kDate],
                kEndHour: values[kEndHour],
                kStartHour: values[kStartHour],
              }),
        kDesc: values[kDesc],
      }
    };

    try {
      closeKeyboard();
      isSubmitData.value = true;
      await Future.delayed(const Duration(milliseconds: 250));
      // // fetch create switch shift
      final fetch = await gql.run(
        RDispensationQuery.create,
        isMutate: true,
        variables: vars,
        showError: false,
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      isSubmitData.value = false;

      dataC.groupMonthYear.value =
          (formHelpers.formData[isDayType.value ? kStartDate : kDate]).value;
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowPending;

      await Future.delayed(const Duration(milliseconds: 150));
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowAll;

      await Future.delayed(const Duration(milliseconds: 250));

      Get.back();

      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
        title: 'Pengajuan Dispensasi Berhasil',
        message:
            'Pengajuan dispensasi Anda berhasil. Anda dapat melihat status dispensasi.',
        typeMsg: DialogMessageType.success,
      ));
    } catch (err) {
      isSubmitData.value = false;

      if (GetKeys.checkError(err)) return;

      String defaultMsg = 'Pengajuan dispensasi Anda gagal. Silakan coba lagi.';

      dialogC.add(DialogMessageModel(
        message: err is Map ? err['message'] ?? defaultMsg : defaultMsg,
        title: 'Pengajuan Dispensasi Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
    }
  }
}
