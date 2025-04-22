import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';

import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/req_details/widgets/leave_cancel_form_bottom_sheet.dart';

class LeaveReqDetailController extends GetxController {
  final loading = true.obs;
  final loadingCancel = false.obs;
  final String? id = Get.parameters['id'];

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final formHelpers = FormHelpers(formData: {
    LeaveVars.cancellationReason: TextEditingController().obs,
  });

  final details = <String, dynamic>{}.obs;
  final comment = '-'.obs;
  final employeeDetails = <String, dynamic>{}.obs;

  final canCheckInCheckOut = false.obs;

  // Timer for interval date & time
  Timer? dateInterval;

  @override
  void onInit() {
    super.onInit();

    getDetails();
    runInterval();
  }

  @override
  onClose() {
    if (dateInterval != null) dateInterval!.cancel();
    super.onClose();
  }

  void runInterval() {
    dateInterval = Timer.periodic(const Duration(seconds: 20), (_) {
      getDetails(withLoading: false);
    });
  }

  Future<void> getDetails({bool withLoading = true}) async {
    try {
      if (withLoading) loading.value = true;

      if (id == null) {
        await Future.delayed(const Duration(milliseconds: 500));
        Get.offNamed(RouteKeys().errorNotFound);
        return;
      }

      final fetch = await gql.run(RLeaveQuery.reqOne, variables: {'id': id});

      if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

      if (fetch['__typename'] != 'LeaveRequest') {
        Get.offNamed(RouteKeys().errorNotFound);
        return;
      }

      employeeDetails.value = fetch['employee'] ?? {};
      final approval = fetch['approvals'] ?? [];
      details.value = {
        ...(fetch),
        "comment": approval.runtimeType == List && approval.isNotEmpty
            ? ((fetch['approvals'] ?? [])[0] ?? {})['comment'] ?? '-'
            : '-'
      };

      if (withLoading) loading.value = false;
    } catch (e) {
      loading.value = false;
      Logger().error({'message': e.toString()});
      Get.back();
    }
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

  void onEdit() async {
    if (dateInterval != null) dateInterval!.cancel();
    await Get.toNamed(RouteKeys().leaveEdit.replaceAll(':id', id ?? ''));
    runInterval();
  }

  void onOpenCancelFormBottomSheet() {
    formHelpers.formData[LeaveVars.cancellationReason].value.text = '';

    Get.bottomSheet(
      const LeaveCancelFormBottomSheet(),
      isScrollControlled: true,
    );
  }

  // TODO: implement cancel leave
  void onCancel() async {}
}
