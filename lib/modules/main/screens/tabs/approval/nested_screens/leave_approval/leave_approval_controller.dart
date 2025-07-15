import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/utils/paginate_helpers.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/models/leave_approval_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/models/leave_approval_tab_model.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';

class LeaveApprovalController extends GetxController {
  final tabActive = RLeaveQuery.statusPending.obs;

  final paginate = PaginateHelpers(rowLimit: RLeaveQuery.rowLimit);

  // data list
  final switchShiftReceiveList = <LeaveApprovalListModel>[].obs;

  // get auth
  final auth = Get.find<AuthCredentialController>();

  // init graphql utils
  final gql = GraphQLHelper();

  void changeTab(String tab) {
    // handdle: check tab value valid
    if (!LeaveApprovalTabtModel.tabs.map((e) => e.value).contains(tab)) {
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
      'level': auth.isStaff() ? 1 : 2,
    };

    if (!withoutLoading) {
      paginate.resetOffside();
      switchShiftReceiveList.value = [];
    }

    final fetch = await gql.run(
      RLeaveQuery.receiveList,
      loadingKey: withoutLoading ? null : LoadingKeys.list,
      variables: vars,
    );

    if (fetch == null) return;

    List<LeaveApprovalListModel> tempData = [];

    Logger().info(tabActive, title: 'status');

    // correcting query offset
    paginate.offsideCorrection(
        totalCount: fetch['totalCount'] is int ? fetch['totalCount'] : 0);

    // TODO:: add employee receiver pp
    for (final dt in fetch['nodes'] is List<Object?> ? fetch['nodes'] : []) {
      final Map employeeReceiver = dt['pegawai'] ?? {};
      final Map employeeAssign = dt['transaksiCuti'] ?? {};
      final Map typeData = employeeAssign['jenisCuti'] ?? {};

      tempData.add(
        LeaveApprovalListModel(
            receiveId: dt['id'],
            leaveId: employeeAssign['id'],
            calcDays: int.parse(employeeAssign['jumlahHari'].toString()),
            typeName: typeData['name'] ?? '-',
            receiveDate: DateTime.parse(employeeAssign['tanggalPengajuan']),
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

  void refreshList(RefreshController controller) async {
    paginate.resetOffside();
    await getList(withoutLoading: true);
    controller.refreshCompleted();
  }

  void nextList(RefreshController controller, _) async {
    paginate.nextOffside();
    await getList(withoutLoading: true, isNext: true);
    controller.loadComplete();
  }
}
