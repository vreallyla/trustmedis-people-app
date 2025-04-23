import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_forgot_attend_query.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/location_helpers.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/data/forgot_attend_data_controller.dart';
import 'package:trustmedis_careezy/features/forgot_attend_menu/forgot_attend/forgot_attend_vars.dart';

class ForgotAttendReqDetailController extends GetxController {
  final loading = true.obs;
  final loadingCancel = false.obs;
  final String? id = Get.parameters['id'];

  final gql = GraphQLHelper();

  // Location helper instance
  final loc = LocationHelpers();

  // Dialog message controller instance
  final dialogC = Get.find<DialogMessageConttroler>();

  final loadingC = Get.find<LoadingController>();

  final dataC = Get.find<ForgotAttendDataController>();
  final formHelpers = FormHelpers(formData: {
    ForgotAttendVars.cancellationReason: TextEditingController().obs,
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
    dateInterval = Timer.periodic(const Duration(seconds: 32), (_) {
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
        await gql.run(RForgotAttendQuery.reqOne, variables: {'id': id});

    if (fetch is! Map || fetch == null || fetch.keys.isEmpty) return;

    if (fetch['__typename'] != 'ForgotAttendanceRequest') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    details.value = fetch;
    employeeDetails.value = fetch['employee'] ?? {};
    comment.value = ((fetch['approvals'] ?? [])[0] ?? {})['comment'] ?? '-';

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

  void onEdit() async {
    if (details[ForgotAttendVars.status] != 'PENDING') return;

    if (dateInterval != null) dateInterval!.cancel();
    await Get.toNamed(RouteKeys().forgotAttendEdit.replaceAll(':id', id ?? ''));
    runInterval();
  }
}
