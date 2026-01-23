import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveDataController extends GetxController {
  final Rx<String?> listCategory =
      DataListWithDateAndCategoryFilterVars.statusRowAll.obs;
  final Rx<DateTime> groupMonthYear = DateTime.now().obs;

  final params = Get.parameters;

  final tabActive = (Get.parameters['approvalId'] != null)
      ? LeaveTabEnum.approver.toString().obs
      : LeaveTabEnum.requester.toString().obs;

  final authC = Get.find<AuthCredentialController>();

  final gql = GraphQLHelper();

  late Worker _everTabActive;

  @override
  void onInit() {
    super.onInit();

    _everTabActive = ever(tabActive, (callback) {
      if (listCategory.value !=
          DataListWithDateAndCategoryFilterVars.statusRowAll) {
        listCategory.value = DataListWithDateAndCategoryFilterVars.statusRowAll;
      }
    });
  }

  @override
  void onReady() {
    super.onReady();
    final approvalId = params['approvalId'];
    final requestId = params['requestId'];

    Future.delayed(Duration(milliseconds: 250), () {
      if (approvalId != null) {
        Get.toNamed(RouteKeys()
            .leaveApprovalDetails
            .replaceAll(':id', approvalId));
      } else if (requestId != null) {
        Get.toNamed(RouteKeys()
            .leaveDetails
            .replaceAll(':id', requestId));
      }
    });
  }

  @override
  void onClose() {
    _everTabActive.dispose();
    super.onClose();
  }

  void onUpdateListFilter(CardTransFilterValue resp) {
    listCategory.value = resp.category;
    groupMonthYear.value = resp.monthYear!;
  }

  Map<String, dynamic> onRequestFilter(
      DataListWithDateAndCategoryFilterModel data) {
    Map vars = {
      "isActive": {"is": true}
    };

    String? status =
        DataListWithDateAndCategoryFilterVars.getStatusQuery(data.category);

    if (status != null) {
      vars = {
        'status': {'eq': status}
      };
    }

    final [start, end] =
        getDateBeforeAndAfterMonth(data.monthYear ?? DateTime.now());

    final String kDate = LeaveVars.date;

    return {
      'filter': {
        'and': [
          {
            "employeeId": {
              'eq': authC.vars.value.employeeId,
            }
          },
          ...(vars.keys.isNotEmpty ? [vars] : []),
          {
            kDate: {
              'lt': end,
            },
          },
          {
            kDate: {
              'gt': start,
            },
          },
        ]
      },
    };
  }

  DataListWithDateAndCategoryFilterRowModel onRequestRow(
      int i, Map<String, dynamic> dt) {
    String status = DataListWithDateAndCategoryFilterVars.getStatusLabel(
      dt['status'],
    );

    return DataListWithDateAndCategoryFilterRowModel(
      title: (dt['leave'] ?? {})['name'] is String
          ? dt['leave']['name']
          : "tidak ada keterangan",
      subtitle1: getCurrentDate(
          date: dt['requestDate'] is String
              ? DateTime.parse(dt['requestDate'])
              : null),
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () => Get.toNamed("${RouteKeys().leave}/${dt['id']}"),
    );
  }

  Map<String, dynamic> onApprovalFilter(
      DataListWithDateAndCategoryFilterModel data) {
    Map vars = {
      "isActive": {"is": true}
    };

    String? status =
        DataListWithDateAndCategoryFilterVars.getStatusQuery(data.category);

    if (status != null) {
      vars = status == 'CANCELLED'
          ? {
              'or': [
                {
                  'status': {'eq': status}
                },
                {
                  "leaveRequest": {
                    "status": {
                      "eq": status,
                    }
                  }
                }
              ]
            }
          : {
              'and': [
                {
                  'status': {'eq': status}
                },
                {
                  "leaveRequest": {
                    "status": {
                      "neq": 'CANCELLED',
                    }
                  }
                }
              ]
            };
    }

    final [start, end] =
        getDateBeforeAndAfterMonth(data.monthYear ?? DateTime.now());

    return {
      'filter': {
        'and': [
          {
            "employeeId": {
              'eq': authC.vars.value.employeeId,
            }
          },
          ...(vars.keys.isNotEmpty ? [vars] : []),
          {
            'createdAt': {
              'lt': end,
            },
          },
          {
            'createdAt': {
              'gt': start,
            },
          },
        ]
      },
    };
  }

  DataListWithDateAndCategoryFilterRowModel onApprovalRow(
      int i, Map<String, dynamic> dt) {
    final request = dt['leaveRequest'] ?? {};
    final employee = request['employee'] ?? {};
    final leave = request['leave'] ?? {};

    String? status = request['status'];
    status = DataListWithDateAndCategoryFilterVars.getStatusLabel(
        status == 'CANCELLED' ? status : dt['status']);

    return DataListWithDateAndCategoryFilterRowModel(
      title: employee['pegawaiNama'] ?? 'Pegawai tidak diketahui',
      subtitle1: dt['createdAt'] != null
          ? getCurrentDate(date: DateTime.parse(dt['createdAt']))
          : '',
      subtitle2: leave['name'] ?? "Pengajuan tidak diketahui",
      subtitle2Iconify: 'tabler:edit',
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () => Get.toNamed("${RouteKeys().leave}/${dt['id']}/approval"),
    );
  }
}
