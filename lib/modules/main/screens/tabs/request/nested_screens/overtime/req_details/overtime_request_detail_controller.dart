import 'dart:async';

import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/keyboard_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_overtime_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/req_details/widgets/overtime_cancel_form_bottom_sheet.dart';

class OvertimeReqDetailController extends GetxController {
  final loading = true.obs;

  final loadingCancel = false.obs;
  final String? id = Get.parameters['id'];

  final dataC = Get.find<OvertimeDataController>();

  final formHelpers = FormHelpers(formData: {
    OvertimeVars.cancellationReason: TextEditingController().obs,
  });

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final details = <String, dynamic>{}.obs;
  final overtimeDetails = <String, dynamic>{}.obs;
  final approvalDetails = [].obs;
  final employeeDetails = <String, dynamic>{}.obs;

  final canCheckInCheckOut = false.obs;

  // Timer for interval date & time
  Timer? dateInterval;

  @override
  void onReady() {
    super.onReady();

    getDetails();
    runInterval();
  }

  @override
  onClose() {
    if (dateInterval != null) dateInterval!.cancel();
    super.onClose();
  }

  void runInterval() {
    dateInterval = Timer.periodic(const Duration(seconds: 36), (_) {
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
        await gql.run(ROvertimeQuery.reqDetail, variables: {'id': id},showQuery: true);

    if (fetch == null || fetch['__typename'] != 'OvertimeRequest') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    approvalDetails.value = (fetch['approvals'] ?? []).toList();
    details.value = fetch;
    overtimeDetails.value = fetch['overtime'] ?? {};
    employeeDetails.value = fetch['employee'] ?? {};

    if (withLoading) loading.value = false;
  }

  // Function to handle location check event
  Future<Map> checkLocEvent() async {
    final getLoc = await loc.determinePosition();

    final vars = {
      "checkin_map": "${getLoc.location.latitude},${getLoc.location.longitude}",
    };

    await Future.delayed(const Duration(milliseconds: 100));

    if (vars['checkin_map'] == null) return throw 'map is null';

    return {'map': vars['checkin_map']!, 'loc': getLoc.detail.title};
  }

  Future<void> onCheckIn() async {
    try {
      if (dateInterval != null) dateInterval!.cancel();
      final loc = await checkLocEvent();

      final fetch = await gql.run(
        details[OvertimeVars.checkin] != null
            ? ROvertimeQuery.checkOut
            : ROvertimeQuery.checkIn,
        variables: {
          "input": {'id': details['id'], 'latLong': loc['map']}
        },
        showError: false,
        loadingKey: LoadingKeys.global,
      );

      if (fetch == null) return;

      getDetails();

      runInterval();

      // await getDetails();
    } on TimeoutException {
      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
          message: 'Request timeout', typeMsg: DialogMessageType.error));
    } on Exception catch (e, i) {
      await Future.delayed(const Duration(milliseconds: 250));

      dialogC.add(const DialogMessageModel(
          message: 'Failed to check in', typeMsg: DialogMessageType.error));
      Logger().error({e, i});
    } catch (e) {
      await Future.delayed(const Duration(milliseconds: 250));

      if (GetKeys.checkError(e)) return;

      if (e is Map && e['message'] is String) {
        if (e['message'].toString().startsWith(
            'Gagal absen dikarenakan tidak dalam jangkauan radius absensi. Masuklah')) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Absensi',
            iconSvgPath: Assets.attendanceLoc,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Gagal absen dikarenakan tidak dalam jangkauan radius absensi.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Absensi',
            iconSvgPath: Assets.attendanceErrorOutOfRadius,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Gagal absen dikarenakan data shift pegawai tidak ditemukan.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Absensi',
            iconSvgPath: Assets.attendanceErrorNoShift,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Data master radius absensi tidak ditemukan.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Absensi',
            buttonChild: const MText(
              text: 'Coba Lagi',
              level: MTextLevel.sm,
              color: Colors.white,
            ),
            iconSvgPath: Assets.attendanceShiftNotRegistered,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Gagal absen dikarenakan belum memasuki waktu checkout.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Gagal Absensi',
            iconSvgPath: Assets.attendanceErrorHoliday,
            typeMsg: DialogMessageType.error,
          ));
        } else if ('Anda belum melakukan Check-Out pada Absensi Jadwal Kerja.' ==
            e['message']) {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Absensi Gagal',
            buttonChild: const MText(
              text: 'Coba Lagi',
              level: MTextLevel.sm,
              color: Colors.white,
            ),
            iconSvgPath: Assets.dialogRemove,
            typeMsg: DialogMessageType.error,
          ));
        } else {
          dialogC.add(DialogMessageModel(
            message: e['message'],
            title: 'Absensi Gagal',
            typeMsg: DialogMessageType.error,
            iconSvgPath: Assets.dialogRemove,
          ));
        }
      }
    }
  }

  void onEdit() async {
    if (details[OvertimeVars.status] != 'PENDING') return;
    if (dateInterval != null) dateInterval!.cancel();
    await Get.toNamed(RouteKeys().overtimeEdit.replaceAll(':id', id ?? ''));
    runInterval();
  }

  void onOpenCancelFormBottomSheet() {
    formHelpers.formData[OvertimeVars.cancellationReason].value.text = '';

    Get.bottomSheet(
      const OvertimeCancelFormBottomSheet(),
      isScrollControlled: true,
    );
  }

  void onCancel() async {
    final kDesc = OvertimeVars.cancellationReason;
    closeKeyboard();
    if (!formHelpers.isValidateValid()) return;

    loadingCancel.value = true;
    Get.back();

    try {
      final fetch = await gql.run(
        ROvertimeQuery.cancelReq,
        showError: false,
        isMutate: true,
        variables: {
          'input': {
            'overtimeRequestID': id,
            kDesc: formHelpers.getTextController(kDesc).text,
          }
        },
      );

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      if (fetch['__typename'] != 'OvertimeRequest') {
        Get.offNamed(RouteKeys().errorNotFound);
        return;
      }

      if (dataC.listCategory.value ==
          DataListWithDateAndCategoryFilterVars.statusRowAll) {
        dataC.listCategory.value =
            DataListWithDateAndCategoryFilterVars.statusRowCancel;
      } else {
        dataC.listCategory.value =
            DataListWithDateAndCategoryFilterVars.statusRowAll;
      }

      dialogC.add(const DialogMessageModel(
        title: 'Pembatalan Berhasil',
        message: 'Pengajuan Lembur berhasil dibatalkan',
        typeMsg: DialogMessageType.success,
      ));

      await getDetails();
    } catch (err) {
      if (GetKeys.checkError(err)) return;

      String defaultMsg = 'Pembatalan Lembur Anda gagal. Silakan coba lagi.';

      dialogC.add(DialogMessageModel(
        message: err is Map ? err['message'] ?? defaultMsg : defaultMsg,
        title: 'Pembatalan Gagal',
        typeMsg: DialogMessageType.error,
        iconSvgPath: Assets.dialogRemove,
      ));
    } finally {
      loadingCancel.value = false;
    }
  }
}
