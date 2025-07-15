// ignore_for_file: unnecessary_cast

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/paginate_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badget_basic_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/leave_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/models/leave_req_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/models/leave_req_types_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/widgets/leave_req_add_bottom_sheet.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';

class LeaveReqController extends GetxController {
  // paginate
  final paginate = PaginateHelpers(rowLimit: RLeaveQuery.rowLimit);

  // data list
  final leaveReqList = <LeaveReqListModel>[].obs;

  // badge info: create data
  final badgeRefs = <LeaveReqTypeModel>[].obs;
  final Rx<BadgeBasicModel> badgeIndi = LeaveVars.badgeLeaveTypeUnset.obs;

  // form submit conds
  final formDisabled = true.obs;

  final screenName = 'leave';

  // form keys
  static String kLeaveType = 'typeId';
  static String kStartDate = 'dateStart';
  static String kEndDate = 'dateEnd';
  static String kReason = 'reason';

  // filter
  final fStatus = RLeaveStatusType.all.obs;

  // filter form keys
  static String kFilterStatus = 'filter_status';

  // get auth
  final auth = Get.find<AuthCredentialController>();

  final alreadySubmit = false.obs;

// init form utils
  final formHelpers = FormHelpers(formData: {
    kLeaveType: <ComboBoxModel>[].obs,
    kStartDate: (DateTime.now() as DateTime?).obs as Rx<DateTime?>,
    kEndDate: (DateTime.now() as DateTime?).obs as Rx<DateTime?>,
    kReason: TextEditingController().obs,
  });

  // init filter form
  final filterFormHelpers =
      FormHelpers(formData: {kFilterStatus: <String>[].obs});

  // init graphql utils
  final gql = GraphQLHelper();

  @override
  void onClose() {
    formHelpers.dispose();
    super.onClose();
  }

  Future<void> getList({
    bool withoutLoading = false,
    bool isNext = false,
  }) async {
    final Map<String, dynamic> vars = {
      'employeeId': auth.vars.value.employeeId,
      'offset': paginate.rowOffside.value,
    };

    if (!withoutLoading) {
      paginate.resetOffside();
    }

    final fetch = await gql.run(
      RLeaveQuery.reqList(fStatus.value),
      loadingKey: withoutLoading ? null : LoadingKeys.list,
      variables: vars,
    );

    if (fetch == null) return;

    List<LeaveReqListModel> tempData = [];

    // correcting query offset
    paginate.offsideCorrection(
        totalCount: fetch['totalCount'] is int ? fetch['totalCount'] : 0);

    // TODO:: add employee receiver pp
    for (final dt in fetch['nodes'] is List<Object?> ? fetch['nodes'] : []) {
      final leaveType = dt['jenisCuti'] ?? {};
      final List approvalProgress =
          dt['approvals'] is List ? dt['approvals'] : [];

      //START: check status
      String reqStatus = RLeaveQuery.statusPending;

      // TODO:: ADD COND -> WHEN OUT OF DATE BY TODAY
      if (approvalProgress.isEmpty ||
          approvalProgress.any(
              (element) => element['status'] == RLeaveQuery.statusRejected)) {
        reqStatus = RLeaveQuery.statusRejected;
      } else if (approvalProgress
              .where(
                  (element) => element['status'] == RLeaveQuery.statusApproved)
              .length ==
          approvalProgress.length) {
        reqStatus = RLeaveQuery.statusApproved;
      }
      //END: check status
      Logger().info({
        'reqId': dt['id'],
        'reqDate': DateTime.parse(dt['tanggalPengajuan']),
        'reqStatus': reqStatus,
        'leaveType': leaveType['name'],
      });
      tempData.add(
        LeaveReqListModel(
            reqId: dt['id'],
            reqDate: DateTime.parse(dt['tanggalPengajuan']),
            reqStatus: reqStatus,
            leaveType: leaveType['name']),
      );
    }
    leaveReqList.value = isNext
        ? [
            ...leaveReqList,
            ...tempData,
          ]
        : tempData;
  }

  Future<void> refreshList(RefreshController controller) async {
    paginate.resetOffside();
    await getList(withoutLoading: true);
    controller.refreshCompleted();
  }

  Future<void> nextList(RefreshController controller, _) async {
    paginate.nextOffside();
    await getList(withoutLoading: true, isNext: true);
    controller.loadComplete();
  }

  Future<List<ComboBoxModel>> getLeaveTypes(String q) async {
    Map<String, dynamic> vars = {
      "q": "%$q%",
      "employeeId": auth.vars.value.employeeId,
    };

    final fetch = await gql.run(
      RLeaveQuery.typeList,
      variables: vars,
    );

    if (fetch == null) return [];

    // final currVal = formHelpers.getComboBoxValues(kLeaveType);
    final List sampleData = (fetch['nodes'] is List ? fetch['nodes'] : []);
    final List<Map<String, dynamic>> finalData = sampleData
        .map((e) => (<String, dynamic>{
              ...(e['cuti'] is Map ? e['cuti'] : {}),
              'balance': e['saldoAkhir']
            }))
        .toList();

    badgeRefs.value = LeaveReqTypeModel.parseFromMap(data: finalData);

    return ComboBoxModel.parseFromMap(
      data: finalData,
      valueKey: 'id',
      labelKey: 'name',
    );
  }

  void openCreateForm() {
    formHelpers.reset();
    formHelpers.removeValidate();
    alreadySubmit.value = false;
    inputTypeChanges(null);
    Get.bottomSheet(
      const LeaveAddBottomSheet(),
      isScrollControlled: true,
    );
  }

  void inputTypeChanges(ComboBoxModel? dt) {
    if (dt == null) {
      badgeIndi.value = LeaveVars.badgeLeaveTypeUnset;
      formDisabled.value = true;
    } else {
      final LeaveReqTypeModel? refs =
          badgeRefs.firstWhereOrNull((e) => e.id == dt.value);

      formDisabled.value = refs == null || refs.balance <= 0;

      badgeIndi.value = LeaveVars.badgeLeaveTypeHasVal(
        refs == null ? 'Unknown' : refs.name,
        refs == null ? 0 : refs.balance,
      );
    }
  }

  Future<void> onSubmit() async {
    if (!formHelpers.isValidateValid()) return;

    final Map<String, dynamic> vars = {
      ...formHelpers.getValues(toIntKeys: [kLeaveType]),
      'employeeId': auth.vars.value.employeeId,
    };

    try {
      await Future.delayed(const Duration(milliseconds: 250));
      // // fetch create switch shift
      final fetch = await gql.run(
        RLeaveQuery.create,
        isMutate: true,
        loadingKey: LoadingKeys.global,
        variables: vars,
      );

      if (fetch == null) return;

      alreadySubmit.value = true;

      // close bottom sheet form
      Get.back();

      getList();
      await Future.delayed(const Duration(milliseconds: 250));

      ToastHelpers().run(
        ToastMessageModel(
          message: Message.create(screenName),
          typeMsg: ToastMessageType.success,
        ),
      );
    } catch (err) {
      Logger().error(err);
    }
  }
}
