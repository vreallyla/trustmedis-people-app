import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_overtime_query.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/overtime_request_detail_controller.dart';

class OvertimeEditController extends GetxController {
  final authC = Get.find<AuthCredentialController>();

  final String? id = Get.parameters['id'];

  final dataC = Get.find<OvertimeDataController>();
  final dialogC = Get.find<DialogMessageConttroler>();
  final detailC = Get.find<OvertimeReqDetailController>();

  final gql = GraphQLHelper();

  final formHelpers = FormHelpers(formData: {
    OvertimeVars.employeeCode: TextEditingController().obs,
    OvertimeVars.employeeName: TextEditingController().obs,
    OvertimeVars.divisionName: TextEditingController().obs,
    OvertimeVars.subDivisionName: TextEditingController().obs,
    OvertimeVars.totalHours: TextEditingController(text: '0 Jam').obs,
    OvertimeVars.location: <ComboBoxModel>[].obs,
    OvertimeVars.overtimeId: <ComboBoxModel>[].obs,
    OvertimeVars.dateStart: (null as DateTime?).obs,
    OvertimeVars.dateEnd: (null as DateTime?).obs,
    OvertimeVars.description: TextEditingController().obs,
    OvertimeVars.target: TextEditingController().obs,
    OvertimeVars.startHour: (null as TimeOfDay?).obs,
    OvertimeVars.endHour: (null as TimeOfDay?).obs,
  });

  final isLoadDataPending = true.obs;
  final isSubmitData = false.obs;

  late Worker _everStartTime;
  late Worker _everEndTime;
  late Worker _everStartDate;
  late Worker _everEndDate;
  late Worker _everDetailChanges;

  @override
  void onReady() {
    userInfo();
    detailC.getDetails();

    super.onReady();

    _everStartTime = ever(formHelpers.formData[OvertimeVars.startHour], (val) {
      final endTime = formHelpers.formData[OvertimeVars.endHour].value;

      final starMinutes = val is TimeOfDay ? timeOfDayToMinutes(val) : null;
      final endMinutes =
          endTime is TimeOfDay ? timeOfDayToMinutes(endTime) : null;

      if (starMinutes != null &&
          endMinutes != null &&
          starMinutes >= endMinutes &&
          isDateEqual(formHelpers.formData[OvertimeVars.dateStart].value,
              formHelpers.formData[OvertimeVars.dateEnd].value)) {
        formHelpers.formData[OvertimeVars.endHour].value = null;
      }

      calcHoursTotal();
    });

    _everEndTime = ever(formHelpers.formData[OvertimeVars.endHour], (val) {
      final startTime = formHelpers.formData[OvertimeVars.startHour].value;

      final endMinutes = val is TimeOfDay ? timeOfDayToMinutes(val) : null;
      final startMinutes =
          startTime is TimeOfDay ? timeOfDayToMinutes(startTime) : null;

      if (startMinutes != null &&
          endMinutes != null &&
          startMinutes >= endMinutes &&
          isDateEqual(formHelpers.formData[OvertimeVars.dateStart].value,
              formHelpers.formData[OvertimeVars.dateEnd].value)) {
        formHelpers.formData[OvertimeVars.startHour].value = null;
      }

      calcHoursTotal();
    });

    _everStartDate = ever(formHelpers.formData[OvertimeVars.dateStart], (_) {
      if (checkDateInputInvalid()) {
        formHelpers.formData[OvertimeVars.dateEnd].value = null;
        formHelpers.formData[OvertimeVars.startHour].value = null;
        formHelpers.formData[OvertimeVars.endHour].value = null;
      }
    });

    _everEndDate = ever(formHelpers.formData[OvertimeVars.dateEnd], (_) {
      if (checkDateInputInvalid()) {
        formHelpers.formData[OvertimeVars.dateStart].value = null;
        formHelpers.formData[OvertimeVars.startHour].value = null;
        formHelpers.formData[OvertimeVars.endHour].value = null;
      }
    });

    _everDetailChanges = ever(detailC.details, (_) {
      final kDateStart = OvertimeVars.dateStart;
      final kDateEnd = OvertimeVars.dateEnd;
      final kOvertimeId = OvertimeVars.overtimeId;
      final kDesc = OvertimeVars.description;
      final kTarget = OvertimeVars.target;
      final kStartHours = OvertimeVars.startHour;
      final kEndHours = OvertimeVars.endHour;
      final kLocation = OvertimeVars.location;

// SET TYPE
      formHelpers.getComboBoxValues(kOvertimeId).value = [
        ComboBoxModel(
            value: detailC.overtimeDetails['id'].toString(),
            label: detailC.overtimeDetails['name'].toString())
      ];

// SET LOCATION
      formHelpers.getComboBoxValues(kLocation).value = [
        ComboBoxModel(
            value: OvertimeVars().locationParseToLabel(
                detailC.details['checkRadius'] is bool &&
                    detailC.details['checkRadius'] == true),
            label: OvertimeVars().locationParseToLabel(
                detailC.details['checkRadius'] is bool &&
                    detailC.details['checkRadius'] == true))
      ];

      // SET DATE START
      formHelpers.getDateValues(kDateStart).value =
          detailC.details[kDateStart] != null
              ? DateTime.parse(detailC.details[kDateStart])
              : null;

      // SET DATE END
      formHelpers.getDateValues(kDateEnd).value =
          detailC.details[kDateEnd] != null
              ? DateTime.parse(detailC.details[kDateEnd])
              : null;

      // SET TIME START
      formHelpers.formData[kStartHours].value =
          detailC.details[kStartHours] != null
              ? parseTimeOfDay(detailC.details[kStartHours])
              : null;

      // SET TIME END
      formHelpers.formData[kEndHours].value = detailC.details[kEndHours] != null
          ? parseTimeOfDay(detailC.details[kEndHours])
          : null;

      // SET DESCRIPTION
      formHelpers.getTextController(kDesc).text = detailC.details[kDesc] ?? '';
      // SET TARGET
      formHelpers.getTextController(kTarget).text =
          detailC.details[kTarget] ?? '';
    });
  }

  @override
  void onClose() {
    Logger().error(authC.vars.value.token);

    _everStartTime.dispose();
    _everEndTime.dispose();
    formHelpers.dispose();
    _everStartDate.dispose();
    _everEndDate.dispose();
    _everDetailChanges.dispose();

    super.onClose();
  }

  bool checkDateInputInvalid() {
    final DateTime? start = formHelpers.formData[OvertimeVars.dateStart].value;
    final DateTime? end = formHelpers.formData[OvertimeVars.dateEnd].value;

    // Get the start and end times from the form
    final TimeOfDay? startTime =
        formHelpers.formData[OvertimeVars.startHour].value;
    final TimeOfDay? endTime = formHelpers.formData[OvertimeVars.endHour].value;

    if (start != null &&
        end != null &&
        startTime != null &&
        endTime != null &&
        isDateEqual(start, end)) {
      // Convert TimeOfDay to minutes since midnight
      int startMinutes = startTime.hour * 60 + startTime.minute;
      int endMinutes = endTime.hour * 60 + endTime.minute;

      if (endMinutes <= startMinutes) {
        formHelpers.formData[OvertimeVars.startHour].value = null;
        formHelpers.formData[OvertimeVars.endHour].value = null;
      } else {
        calcHoursTotal();
      }
    } else {
      calcHoursTotal();
    }

    return start != null && end != null && isDateGreater(start, end);
  }

  /// Calculates the total hours between the start and end times.
  /// Updates the total hours in the form.
  void calcHoursTotal() {
    // Get the start and end dates from the form
    final DateTime? dateStartRef =
        formHelpers.formData[OvertimeVars.dateStart].value;
    final DateTime? dateEndRef =
        formHelpers.formData[OvertimeVars.dateEnd].value;
    final DateTime? dateStart = dateStartRef != null
        ? DateTime(dateStartRef.year, dateStartRef.month, dateStartRef.day)
        : null;
    final DateTime? dateEnd = dateEndRef != null
        ? DateTime(dateEndRef.year, dateEndRef.month, dateEndRef.day)
        : null;

    // Get the start and end times from the form
    final TimeOfDay? startTime =
        formHelpers.formData[OvertimeVars.startHour].value;
    final TimeOfDay? endTime = formHelpers.formData[OvertimeVars.endHour].value;

    // If either start time or end time is null, set total hours to '0 Jam'
    if (startTime == null || endTime == null) {
      formHelpers.getTextController(OvertimeVars.totalHours).text = '0 Jam';
      return;
    }

    // If start and end dates are not null and not equal, add 24 hours for each day difference
    if (dateStart != null &&
        dateEnd != null &&
        !isDateEqual(dateStart, dateEnd)) {
      final int dayDifference = dateEnd.difference(dateStart).inDays - 1;

      final double dayStartTotalHours = calculateHourDifference(
          startTime, const TimeOfDay(hour: 24, minute: 0));
      final double dayEndTotalHours =
          calculateHourDifference(const TimeOfDay(hour: 0, minute: 0), endTime);
      final int totalHours = (dayStartTotalHours + dayEndTotalHours).round();

      Logger().error(
          ['check', dayDifference, dayStartTotalHours, dayEndTotalHours]);

      formHelpers.getTextController(OvertimeVars.totalHours).text =
          '${totalHours + (dayDifference * 24)} Jam';
    } else {
      // Calculate the total hours and update the form
      final int totalHours = calculateRoundedHourDifference(startTime, endTime);
      formHelpers.getTextController(OvertimeVars.totalHours).text =
          '$totalHours Jam';
    }
  }

  void userInfo() async {
    isLoadDataPending.value = true;

    final fetch = await gql.run(
      AuthQuery.check,
    );

    if (fetch == null || fetch['__typename'] != 'User') return;

    formHelpers.getTextController(OvertimeVars.employeeCode).text =
        fetch['pegawai']['pegawaiNomor'];
    formHelpers.getTextController(OvertimeVars.employeeName).text =
        fetch['pegawai']['pegawaiNama'];
    formHelpers.getTextController(OvertimeVars.divisionName).text =
        (fetch['pegawai']['divisi'] ?? {})['name'] ?? '-';
    formHelpers.getTextController(OvertimeVars.subDivisionName).text =
        (fetch['pegawai']['subDivisi'] ?? {})['name'] ?? '-';

    isLoadDataPending.value = false;
  }

  Future<List> fetchOvertimeTypes(String q) async {
    final fetch =
        await gql.run(ROvertimeQuery.reqTypes, variables: {'name': "%$q%"});

    if (fetch == null ||
        fetch['__typename'] != 'MasterOvertimeConnection' ||
        fetch['nodes'] is! List) {
      return [];
    }

    return fetch['nodes'].toList();
  }

  void onSubmit() async {
    Logger().info('message');
    if (!formHelpers.isValidateValid()) return;
    Logger().info('message 1');

    final kDateStart = OvertimeVars.dateStart;
    final kDateEnd = OvertimeVars.dateEnd;
    final kOvertimeId = OvertimeVars.overtimeId;
    final kDesc = OvertimeVars.description;
    final kTarget = OvertimeVars.target;
    final kStartHours = OvertimeVars.startHour;
    final kEndHours = OvertimeVars.endHour;
    final kLocation = OvertimeVars.location;

    final Map<String, dynamic> values = formHelpers.getValues();

    final Map<String, dynamic> vars = {
      'id': id!,
      "update": {
        kDateStart: values[kDateStart],
        kDateEnd: values[kDateEnd],
        kDesc: values[kDesc],
        kTarget: values[kTarget],
        kOvertimeId: int.parse(values[kOvertimeId]),
        kStartHours: values[kStartHours],
        kEndHours: values[kEndHours],
        kLocation: values[kLocation] == LocationTypeEnum.onPremise.toString(),
      }
    };

    try {
      closeKeyboard();
      isSubmitData.value = true;
      await Future.delayed(const Duration(milliseconds: 250));
      // // fetch create switch shift
      final fetch = await gql.run(
        ROvertimeQuery.update,
        isMutate: true,
        variables: vars,
        showError: false,
      );

      if (fetch == null) return;

      isSubmitData.value = false;

      dataC.groupMonthYear.value =
          formHelpers.formData[OvertimeVars.dateStart].value;
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowPending;
      dataC.switchReloadData.value = !dataC.switchReloadData.value;

      await Future.delayed(const Duration(milliseconds: 250));

      detailC.getDetails(withLoading: true);

      Get.back();

      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
        message:
            'Pengajuan lembur Anda berhasil diperbarui. Lakukan presensi sebelum lembur.',
        title: 'Update  Lembur Berhasil',
        typeMsg: DialogMessageType.success,
      ));
    } catch (err) {
      isSubmitData.value = false;

      final hasMsg = err is Map && err.containsKey('message');

      if (GetKeys.checkError(err)) return;

      detailC.getDetails(withLoading: true);

      dialogC.add(DialogMessageModel(
        message: hasMsg
            ? err['message']
            : 'Pembaruan Pengajuan lembur Anda gagal. Silakan coba lagi.',
        title: 'Update Lembur Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));

      Logger().error(err);
    }
  }
}
