import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/paginate_helpers.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/models/shift_switch_approval_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/shift_switch_approval/models/shift_switch_approval_tab_model.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';

class ShiftSwitchApprovalController extends GetxController {
  final tabActive = RShiftQuery.statusPending.obs;

  final paginate = PaginateHelpers(rowLimit: RShiftQuery.rowLimit);

  // data list
  final switchShiftReceiveList = <ShiftSwitchApprovalListModel>[].obs;

  // get auth
  final auth = Get.find<AuthCredentialController>();

  // init graphql utils
  final gql = GraphQLHelper();

  void changeTab(String tab) {
    // handdle: check tab value valid
    if (!ShiftSwitchApprovalTabtModel.tabs.map((e) => e.value).contains(tab)) {
      Logger().error('tab is invalid!');
      return;
    }

    // fetch data by status tab
    tabActive.value = tab;
    getList();

    //  update tab value
    tabActive.value = tab;
  }

  // TODO:: ADD COND -> WHEN OUT OF DATE BY TODAY
  Future<void> getList({
    bool withoutLoading = false,
    bool isNext = false,
  }) async {
    final Map<String, dynamic> vars = {
      'employeeId': auth.vars.value.employeeId,
      'offset': paginate.rowOffside.value,
      'status': tabActive.value,
      'level': auth.isStaff() ? 2 : 3,
      'prevLevel': auth.isStaff() ? 1 : 2,
    };

    if (!withoutLoading) {
      paginate.resetOffside();
      switchShiftReceiveList.value = [];
    }

    final fetch = await gql.run(
      RShiftQuery.receiveList,
      loadingKey: withoutLoading ? null : LoadingKeys.list,
      variables: vars,
    );

    if (fetch == null) return;

    List<ShiftSwitchApprovalListModel> tempData = [];

    Logger().info(tabActive, title: 'status');

    // correcting query offset
    paginate.offsideCorrection(
        totalCount: fetch['totalCount'] is int ? fetch['totalCount'] : 0);

    // TODO:: add employee receiver pp
    for (final dt in fetch['nodes'] is List<Object?> ? fetch['nodes'] : []) {
      final Map employeeReceiver = dt['pegawai'] ?? {};
      final Map employeeAssign = dt['shiftChange'] ?? {};

      tempData.add(
        ShiftSwitchApprovalListModel(
            receiveId: dt['id'],
            shiftId: employeeAssign['id'],
            receiveDate: DateTime.parse(employeeAssign['tanggalTukar']),
            employeePhoto: employeeReceiver['user'] != null
                ? employeeReceiver['user']['profilePhotoUrl']
                : null,
            employeeName: employeeReceiver['pegawaiNama']),
      );
    }

    switchShiftReceiveList.value = isNext
        ? [
            ...switchShiftReceiveList,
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
