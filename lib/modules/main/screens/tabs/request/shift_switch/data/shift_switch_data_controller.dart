import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchDataController extends GetxController {
  final Rx<String?> listCategory =
      DataListWithDateAndCategoryFilterVars.statusRowAll.obs;
  final Rx<DateTime> groupMonthYear = DateTime.now().obs;

  final authC = Get.find<AuthCredentialController>();

  final params = Get.parameters;

  final tabActive = (Get.parameters['approvalId'] != null)
      ? ShiftSwitchTabEnum.approver.toString().obs
      : ShiftSwitchTabEnum.requester.toString().obs;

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
            .shiftSwitchApprovalDetails
            .replaceAll(':id', approvalId));
      } else if (requestId != null) {
        Get.toNamed(
            RouteKeys().shiftSwitchDetails.replaceAll(':id', requestId));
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
      "aktif": {"is": true}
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

    return {
      'filter': {
        'and': [
          {
            'pegawaiId': {
              'eq': authC.vars.value.employeeId,
            }
          },
          ...(vars.keys.isNotEmpty ? [vars] : []),
          {
            'and': [
              {
                'tanggalTukar': {
                  'lt': end,
                },
              },
              {
                'tanggalTukar': {
                  'gt': start,
                },
              },
            ]
          },
        ]
      },
    };
  }

  DataListWithDateAndCategoryFilterRowModel onRequestRow(
      dynamic i, Map<String, dynamic> dt) {
    String status = DataListWithDateAndCategoryFilterVars.getStatusLabel(
      dt['status'],
    );

    return DataListWithDateAndCategoryFilterRowModel(
      title: 'Tukar Shift',
      subtitle1: dt['tanggalTukar'] is String
          ? getCurrentDate(date: DateTime.parse(dt['tanggalTukar']))
              .split(', ')[1]
          : 'Tanggal belum diset',
      subtitle2: dt['shiftAkhir']?['nama'] ?? "Shift tidak diketahui",
      iconifyLeft: Assets.transLeave,
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () => Get.toNamed("${RouteKeys().shiftSwitch}/${dt['id']}"),
    );
  }

  Map<String, dynamic> onApprovalFilter(
      DataListWithDateAndCategoryFilterModel data) {
    Map vars = {
      "aktif": {"is": true},
      "shiftChange": {
        "aktif": {"is": true}
      }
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
                  "shiftChange": {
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
                  "shiftChange": {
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
            "pegawaiId": {
              'eq': authC.vars.value.employeeId,
            }
          },
          ...(vars.keys.isNotEmpty ? [vars] : []),
          {
            'and': [
              {
                'created_date': {
                  'lt': end,
                },
              },
              {
                'created_date': {
                  'gt': start,
                },
              },
            ]
          },
        ]
      },
    };
  }

  DataListWithDateAndCategoryFilterRowModel onApprovalRow(
      dynamic i, Map<String, dynamic> row) {
    final dt = row['shiftChange'] ?? {};

    String? status = dt['status'];
    status = DataListWithDateAndCategoryFilterVars.getStatusLabel(
        status == 'CANCELLED' ? status : row['status']);

    return DataListWithDateAndCategoryFilterRowModel(
      title: dt['pegawaiPemohon']?['pegawaiNama'] ?? "Pengaju tidak diketahui",
      subtitle1: dt['tanggalTukar'] is String
          ? getCurrentDate(date: DateTime.parse(dt['tanggalTukar']))
              .split(', ')[1]
          : 'Tanggal belum diset',
      subtitle2: dt['shiftAkhir']?['nama'] ?? "Shift tidak diketahui",
      iconifyLeft: Assets.transLeave,
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () =>
          Get.toNamed("${RouteKeys().shiftSwitch}/${row['id']}/approval"),
    );
  }
}
