import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/message.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_employee_query.dart';
import 'package:trustmedis_careezy/common/queries/masters/m_shift_query.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

import 'package:trustmedis_careezy/common/utils/paginate_helpers.dart';
import 'package:trustmedis_careezy/common/utils/toast_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox_bottom_sheet/input_combobox_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/models/shift_switch_req_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/models/shift_switch_req_tab_model.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/widgets/shift_switch_req_add_bottom_sheet.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';

class ShiftSwitchReqController extends GetxController {
  // paginate
  final paginate = PaginateHelpers(rowLimit: RShiftQuery.rowLimit);

  // filter
  final fStatus = RShiftStatusType.all.obs;

  // data list
  final switchShiftReqList = <ShiftSwitchReqListModel>[].obs;

  final String screenName = 'switch shift';

  // get auth
  final auth = Get.find<AuthCredentialController>();

  final alreadySubmit = false.obs;

  // form keys
  static String kDate = 'tanggalTukar';
  static String kcurrShift = 'shiftIdAwal';
  static String knewShift = 'shiftIdAkhir';
  static String kReason = 'alasanTukar';
  static String kEmployeeReceiverId = 'pegawaiIdKepada';
  static String kOwnEmployeeId = 'pegawaiId';

// filter form keys
  static String kFilterStatus = 'filter_status';

// init form utils
  final formHelpers = FormHelpers(formData: {
    // ignore: unnecessary_cast
    kDate: (DateTime.now() as DateTime?).obs as Rx<DateTime?>,
    kcurrShift: <ComboBoxModel>[].obs,
    knewShift: <ComboBoxModel>[].obs,
    kReason: TextEditingController().obs,
    kEmployeeReceiverId: <ComboBoxModel>[].obs,
  });

// init filter form
  final filterFormHelpers =
      FormHelpers(formData: {kFilterStatus: <String>[].obs});

  // init graphql utils
  final gql = GraphQLHelper();

  late Worker _ever;

  @override
  void onInit() {
    // reset value new shift when curr shift has same value
    _ever = ever(formHelpers.getComboBoxValues(kcurrShift), (val) {
      final currVal = val.isNotEmpty ? val[0].value : false;
      final newVal = formHelpers.getComboBoxValues(knewShift).isNotEmpty
          ? formHelpers.getComboBoxValues(knewShift)[0].value
          : null;

      if (currVal == newVal) {
        formHelpers.getComboBoxValues(knewShift).value = [];
      }
    });

    super.onInit();
  }

  @override
  void onClose() {
    // run -> dispose listener
    formHelpers.dispose();
    formHelpers.removeValidate();
    _ever.dispose();
    super.onClose();
  }

  void openCreateForm() {
    formHelpers.reset();
    formHelpers.removeValidate();
    alreadySubmit.value = false;
    Get.bottomSheet(
      const ShiftSwitchReqAddBottomSheet(),
      isScrollControlled: true,
    );
  }

  void openStaffFungsiOpts({bool withoutBack = false}) {
    if (!withoutBack) {
      // exc: invalid validate handdle
      if (!formHelpers.isValidateValid()) return;

      Get.back();
    } else {
      alreadySubmit.value = false;
    }

    void onCloseNextForm() {
      Get.back();

      if (!alreadySubmit.value) {
        Get.bottomSheet(
          const ShiftSwitchReqAddBottomSheet(),
          isScrollControlled: true,
        );
      }
    }

    Future<void> onSubmit(RxList<ComboBoxModel> vals) async {
      final employeeReceiverVal =
          formHelpers.getComboBoxValues(kEmployeeReceiverId);

      // handdle: employee receiver unset
      if (vals.isEmpty) {
        // open dialog warning message
        DialogHelpers().run(DialogMessageModel(
          message: Message.warnChooseData('Employee'),
          title: "Warning",
          typeMsg: DialogMessageType.error,
        ));

        return;
      }

      // update new value
      employeeReceiverVal.value = vals.toList();

      Map<String, dynamic> vars = {
        ...formHelpers.getValues(),
        kOwnEmployeeId: auth.vars.value.employeeId,
      };

      //  init vars for fetch
      vars = {
        ...vars,
        knewShift: int.parse(vars[knewShift].toString()),
        kcurrShift: int.parse(vars[kcurrShift].toString()),
        kEmployeeReceiverId: int.parse(vars[kEmployeeReceiverId].toString()),
        kOwnEmployeeId: int.parse(vars[kOwnEmployeeId].toString()),
      };

      try {
        await Future.delayed(const Duration(milliseconds: 250));
        // // fetch create switch shift
        final fetch = await gql.run(
          RShiftQuery.createReq,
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

    Future<List<ComboBoxModel>> getEmployeeByShift(String q, _) async {
      final Map<String, dynamic> vars = {
        'q': "%$q%", // for filter
        'escapeEmployeeId': auth.vars.value.employeeId, // get value from ls
        'pegawaiShiftId':
            int.parse(formHelpers // get value from new shift input
                .getComboBoxValues(knewShift)[0]
                .value
                .toString())
      };

      final fetch = await gql.run(
        MEmployeeQuery.listByShift,
        variables: vars,
      );

      if (fetch == null) return [];

      final List sampleData = (fetch['nodes'] is List ? fetch['nodes'] : []);
      final List<Map<String, dynamic>> finalData = sampleData
          .map(
            (e) => {
              'id': e['id'],
              'nama': e['pegawaiNama'],
            },
          )
          .toList();

      return ComboBoxModel.parseFromMap(
        data: finalData,
        valueKey: 'id',
        labelKey: 'nama',
      );
    }

    Get.bottomSheet(
      InputComboBoxBottomSheet(
        onExc: onSubmit,
        label: 'Assigne Shift To',
        labelExc: 'Assigne',
        name: kEmployeeReceiverId,
        formHelpers: formHelpers,
        isMulti: true,
        onFilter: getEmployeeByShift,
      ),
      isScrollControlled: true,
    ).whenComplete(onCloseNextForm);
  }

  Future<List<ComboBoxModel>> getMShiftList(
      {required String q, bool isNewShift = false}) async {
    Map<String, dynamic> vars = {
      "q": "%$q%",
    };

    if (!isNewShift) {
      vars = {
        ...vars,
        "employeeId": auth.vars.value.employeeId,
      };
    }

    final fetch = await gql.run(
      isNewShift ? MShiftQuery.list : MShiftQuery.listByEqEmployeeId,
      variables: vars,
    );

    if (fetch == null) return [];

    final currVal = formHelpers.getComboBoxValues(kcurrShift);
    final List sampleData = (fetch['nodes'] is List ? fetch['nodes'] : []);
    final List finalData = !isNewShift || currVal.isEmpty
        ? sampleData
        : sampleData
            .where(
              (e) => (currVal[0].value != e['id']),
            )
            .toList();

    return ComboBoxModel.parseFromMap(
      data: finalData,
      valueKey: 'id',
      labelKey: 'nama',
    );
  }

  Future<void> getList({
    bool withoutLoading = false,
    bool isNext = false,
  }) async {
    final Map<String, dynamic> vars = {
      'pegawaiId': auth.vars.value.employeeId,
      'offset': paginate.rowOffside.value,
    };

    if (!withoutLoading) {
      paginate.resetOffside();
    }

    final fetch = await gql.run(
      RShiftQuery.reqList(status: fStatus.value),
      loadingKey: withoutLoading ? null : LoadingKeys.list,
      variables: vars,
    );

    if (fetch == null) return;

    List<ShiftSwitchReqListModel> tempData = [];

    Logger().info(fStatus);

    // correcting query offset
    paginate.offsideCorrection(
        totalCount: fetch['totalCount'] is int ? fetch['totalCount'] : 0);

    // TODO:: add employee receiver pp
    for (final dt in fetch['nodes'] is List<Object?> ? fetch['nodes'] : []) {
      final employeeReceiver = dt['pegawaiPenerima'] ?? {};
      final List approvalProgress =
          dt['approvals'] is List ? dt['approvals'] : [];
      // final userData = employeeReceiver['user'] ?? {};

      //START: check status
      String reqStatus = ShiftSwitchReqTabModel.tPending;

      // TODO:: ADD COND -> WHEN OUT OF DATE BY TODAY
      if (approvalProgress.isEmpty ||
          approvalProgress.any((element) =>
              element['status'] == ShiftSwitchReqTabModel.tRejected)) {
        reqStatus = ShiftSwitchReqTabModel.tRejected;
      } else if (approvalProgress
              .where((element) =>
                  element['status'] == ShiftSwitchReqTabModel.tApproved)
              .length ==
          approvalProgress.length) {
        reqStatus = ShiftSwitchReqTabModel.tApproved;
      }
      //END: check status

      tempData.add(
        ShiftSwitchReqListModel(
            reqId: dt['id'],
            reqDate: DateTime.parse(dt[kDate]),
            reqStatus: reqStatus,
            employeeName: employeeReceiver['pegawaiNama']),
      );
    }

    switchShiftReqList.value = isNext
        ? [
            ...switchShiftReqList,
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
}
