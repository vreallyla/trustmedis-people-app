import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_forgot_attend_query.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/data/forgot_attend_data_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/req_details/forgot_attend_req_detail_controller.dart';

class ForgotAttendEditController extends GetxController {
  final authC = Get.find<AuthCredentialController>();
  final String? id = Get.parameters['id'];

  final dataC = Get.find<ForgotAttendDataController>();
  final dialogC = Get.find<DialogMessageConttroler>();
  final detailC = Get.find<ForgotAttendReqDetailController>();

  final gql = GraphQLHelper();

  final formHelpers = FormHelpers(formData: {
    ForgotAttendVars.employeeCode: TextEditingController().obs,
    ForgotAttendVars.employeeName: TextEditingController().obs,
    ForgotAttendVars.divisionName: TextEditingController().obs,
    ForgotAttendVars.subDivisionName: TextEditingController().obs,
    ForgotAttendVars.type: <ComboBoxModel>[].obs,
    ForgotAttendVars.entryDate: (null as DateTime?).obs,
    ForgotAttendVars.exitDate: (null as DateTime?).obs,
    ForgotAttendVars.checkinTime: (null as TimeOfDay?).obs,
    ForgotAttendVars.checkoutTime: (null as TimeOfDay?).obs,
    ForgotAttendVars.description: TextEditingController().obs,
  });

  final isLoadDataPending = true.obs;
  final isSubmitData = false.obs;

  late Worker _everType;
  late Worker _everStartTime;
  late Worker _everEndTime;
  late Worker _everStartDate;
  late Worker _everEndDate;
  late Worker _everDetailChanges;

  @override
  void onInit() {
    super.onInit();

    _everType = ever(formHelpers.formData[ForgotAttendVars.type], (value) {
      formHelpers.removeValidateMessage(ForgotAttendVars.checkinTime);
      formHelpers.removeValidateMessage(ForgotAttendVars.checkoutTime);
      if (value is! List<ComboBoxModel>) {
        return;
      }
      if (value.isEmpty) {
        formHelpers.formData[ForgotAttendVars.checkinTime].value = null;
        formHelpers.formData[ForgotAttendVars.checkoutTime].value = null;
      } else if ((value)[0].value == 'Lupa jam masuk') {
        formHelpers.formData[ForgotAttendVars.checkoutTime].value = null;
      } else if ((value)[0].value == 'Lupa jam keluar') {
        formHelpers.formData[ForgotAttendVars.checkinTime].value = null;
      }
    });
    _everStartTime =
        ever(formHelpers.formData[ForgotAttendVars.checkinTime], (_) {
      if (checkTimeInputInvalid()) {
        Future.delayed(const Duration(milliseconds: 250), () {
          formHelpers.formData[ForgotAttendVars.checkoutTime].value = null;
        });
      }
    });

    _everEndTime =
        ever(formHelpers.formData[ForgotAttendVars.checkoutTime], (_) {
      if (checkTimeInputInvalid()) {
        Future.delayed(const Duration(milliseconds: 250), () {
          formHelpers.formData[ForgotAttendVars.checkinTime].value = null;
        });
      }
    });

    _everStartDate =
        ever(formHelpers.formData[ForgotAttendVars.entryDate], (_) {
      if (checkDateInputInvalid()) {
        Future.delayed(const Duration(milliseconds: 250), () {
          formHelpers.formData[ForgotAttendVars.exitDate].value = null;
        });
      }
    });

    _everEndDate = ever(formHelpers.formData[ForgotAttendVars.exitDate], (_) {
      if (checkDateInputInvalid()) {
        Future.delayed(const Duration(milliseconds: 250), () {
          formHelpers.formData[ForgotAttendVars.entryDate].value = null;
        });
      }
    });

    _everDetailChanges = ever(detailC.details, (val) {
      final kType = ForgotAttendVars.type;
      final kEntryDate = ForgotAttendVars.entryDate;
      final kExitDate = ForgotAttendVars.exitDate;
      final kCheckinTime = ForgotAttendVars.checkinTime;
      final kCheckoutTime = ForgotAttendVars.checkoutTime;
      final kDesc = ForgotAttendVars.description;

      formHelpers.getComboBoxValues(kType).value = [
        ComboBoxModel(
          label: val[kType],
          value: val[kType],
        )
      ];

      if (val[kEntryDate] != null) {
        formHelpers.getDateValues(kEntryDate).value =
            DateTime.parse(val[kEntryDate]);
      }

      if (val[kExitDate] != null) {
        formHelpers.getDateValues(kExitDate).value =
            DateTime.parse(val[kExitDate]);
      }

      formHelpers.formData[kCheckinTime].value =
          detailC.details[kCheckinTime] != null
              ? parseTimeOfDay(detailC.details[kCheckinTime])
              : null;

      formHelpers.formData[kCheckoutTime].value =
          detailC.details[kCheckoutTime] != null
              ? parseTimeOfDay(detailC.details[kCheckoutTime])
              : null;

      // SET DESCRIPTION
      formHelpers.getTextController(kDesc).text = detailC.details[kDesc] ?? '';
    });
  }

  @override
  void onReady() {
    userInfo();
    detailC.getDetails();
    super.onReady();
  }

  @override
  void onClose() {
    Logger().error(authC.vars.value.token);
    _everType.dispose();
    _everStartTime.dispose();
    _everEndTime.dispose();
    formHelpers.reset();
    _everStartDate.dispose();
    _everEndDate.dispose();
    _everDetailChanges.dispose();

    super.onClose();
  }

  bool checkDateInputInvalid() {
    final DateTime? start =
        formHelpers.formData[ForgotAttendVars.entryDate].value;
    final DateTime? end = formHelpers.formData[ForgotAttendVars.exitDate].value;

    final endTime = formHelpers.formData[ForgotAttendVars.checkoutTime].value;
    final startTime = formHelpers.formData[ForgotAttendVars.checkinTime].value;

    final starMinutes =
        startTime is TimeOfDay ? timeOfDayToMinutes(startTime) : null;
    final endMinutes =
        endTime is TimeOfDay ? timeOfDayToMinutes(endTime) : null;

    final bool isBackTime =
        starMinutes != null && endMinutes != null && starMinutes >= endMinutes;
    final bool isNextDay =
        start != null && end != null && isDateLower(start, end);

    Future.delayed(const Duration(milliseconds: 250), () {
      if (isBackTime && !isNextDay) {
        formHelpers.formData[ForgotAttendVars.checkoutTime].value = null;
        formHelpers.formData[ForgotAttendVars.checkinTime].value = null;
      }
    });

    return start != null && end != null && isDateGreater(start, end);
  }

  bool checkTimeInputInvalid() {
    final startTime = formHelpers.formData[ForgotAttendVars.checkinTime].value;
    final endTime = formHelpers.formData[ForgotAttendVars.checkoutTime].value;

    final DateTime? startDate =
        formHelpers.formData[ForgotAttendVars.entryDate].value;
    final DateTime? endEnd =
        formHelpers.formData[ForgotAttendVars.exitDate].value;
    final bool isNextDay =
        startDate != null && endEnd != null && isDateLower(startDate, endEnd);

    final endMinutes =
        endTime is TimeOfDay ? timeOfDayToMinutes(endTime) : null;
    final startMinutes =
        startTime is TimeOfDay ? timeOfDayToMinutes(startTime) : null;

    return (startMinutes != null &&
        endMinutes != null &&
        startMinutes >= endMinutes &&
        !isNextDay);
  }

  void userInfo() async {
    isLoadDataPending.value = true;

    final fetch = await gql.run(
      AuthQuery.check,
    );
    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'User') return;

    formHelpers.getTextController(ForgotAttendVars.employeeCode).text =
        fetch['pegawai']['pegawaiNomor'];
    formHelpers.getTextController(ForgotAttendVars.employeeName).text =
        fetch['pegawai']['pegawaiNama'];
    formHelpers.getTextController(ForgotAttendVars.divisionName).text =
        (fetch['pegawai']['divisi'] ?? {})['name'] ?? '-';
    formHelpers.getTextController(ForgotAttendVars.subDivisionName).text =
        (fetch['pegawai']['subDivisi'] ?? {})['name'] ?? '-';

    isLoadDataPending.value = false;
  }

  Future<List> fetchForgotAttendTypes(String q) async {
    // final fetch =
    //     await gql.run(RForgotAttendQuery.reqTypes, variables: {'name': "%$q%"});

    // if (fetch == null ||
    //     fetch['__typename'] != 'MasterForgotAttendConnection' ||
    //     fetch['nodes'] is! List) return [];

    // return fetch['nodes'].toList();
    return [];
  }

  void onSubmit() async {
    if (!formHelpers.isValidateValid()) return;

    final kType = ForgotAttendVars.type;
    final kEntryDate = ForgotAttendVars.entryDate;
    final kExitDate = ForgotAttendVars.exitDate;
    final kCheckinTime = ForgotAttendVars.checkinTime;
    final kCheckoutTime = ForgotAttendVars.checkoutTime;
    final kDesc = ForgotAttendVars.description;

    final Map<String, dynamic> values = formHelpers.getValues();

    final Map<String, dynamic> vars = {
      "id": int.parse(id!),
      "update": {
        kType: values[kType],
        kEntryDate: values[kEntryDate],
        kExitDate: values[kExitDate],
        kCheckinTime: values[kCheckinTime],
        kCheckoutTime: values[kCheckoutTime],
        kDesc: values[kDesc],
      }
    };

    try {
      closeKeyboard();
      isSubmitData.value = true;
      await Future.delayed(const Duration(milliseconds: 250));
      // // fetch create switch shift
      final fetch = await gql.run(
        RForgotAttendQuery.update,
        isMutate: true,
        variables: vars,
        showError: false,
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      isSubmitData.value = false;

      dataC.groupMonthYear.value = formHelpers.formData[kEntryDate].value;
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowPending;

      await Future.delayed(const Duration(milliseconds: 150));
      dataC.listCategory.value =
          DataListWithDateAndCategoryFilterVars.statusRowAll;

      await Future.delayed(const Duration(milliseconds: 250));

      detailC.getDetails(withLoading: true);
      Get.back();

      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
        message:
            'Pengajuan lupa absensi Anda berhasil diperbarui. Anda dapat melihat status lupa absensi.',
        title: 'Update Lupa Absensi Berhasil',
        typeMsg: DialogMessageType.success,
      ));
    } catch (err) {
      isSubmitData.value = false;

      if (GetKeys.checkError(err)) return;

      String defaultMsg =
          'Pembaruan Pengajuan lupa absensi Anda gagal. Silakan coba lagi.';

      dialogC.add(DialogMessageModel(
        message: err is Map ? err['message'] ?? defaultMsg : defaultMsg,
        title: 'Update Lupa Absensi Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
    }
  }
}
