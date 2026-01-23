import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationDataController extends GetxController {
  final Rx<String?> listCategory =
      DataListWithDateAndCategoryFilterVars.statusRowAll.obs;
  final Rx<DateTime> groupMonthYear = DateTime.now().obs;

  final params = Get.parameters;

  final tabActive = ((Get.parameters['approvalId'] != null)
          ? DispensationTabEnum.approver.toString()
          : DispensationTabEnum.requester.toString())
      .obs;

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
            .dispensationApprovalDetails
            .replaceAll(':id', approvalId));
      } else if (requestId != null) {
        Get.toNamed(
            RouteKeys().dispensationDetails.replaceAll(':id', requestId));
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
            'and': [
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
        ]
      },
    };
  }

  DataListWithDateAndCategoryFilterRowModel onRequestRow(
      int i, Map<String, dynamic> dt) {
    String status = DataListWithDateAndCategoryFilterVars.getStatusLabel(
      dt['status'],
    );

    final dispen = dt['dispensation'] ?? {};
    String? startDayDate =
        dt['startDate'] == dt['endDate'] || dt['startDate'] is! String
            ? null
            : (dt['startDate'].split('-')[2]);

    if (startDayDate != null) {
      startDayDate =
          startDayDate[0] == '0' ? startDayDate.substring(1) : startDayDate;
    }

    return DataListWithDateAndCategoryFilterRowModel(
      title: dispen['name'] is String ? dispen['name'] : "tidak ada keterangan",
      subtitle1: dispen['type'] == 'Harian'
          ? dt['startDate'] != null && dt['endDate'] != null
              ? '${startDayDate != null ? '$startDayDate-' : ''}${getCurrentDate(date: dt['endDate'] is String ? DateTime.parse(dt['endDate']) : null).split(', ')[1]}'
              : 'Tanggal belum diset'
          : dt['date'] is String
              ? getCurrentDate(date: DateTime.parse(dt['date'])).split(', ')[1]
              : 'Tanggal belum diset',
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () => Get.toNamed("${RouteKeys().dispensation}/${dt['id']}"),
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
                  "dispensationRequest": {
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
                  "dispensationRequest": {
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
            'and': [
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
        ]
      },
    };
  }

  DataListWithDateAndCategoryFilterRowModel onApprovalRow(
      int i, Map<String, dynamic> dt) {
    final request = dt['dispensationRequest'] ?? {};
    final employee = request['employee'] ?? {};
    final dispensation = request['dispensation'] ?? {};
    String? startDayDate = request['startDate'] == request['endDate'] ||
            request['startDate'] is! String
        ? null
        : (request['startDate'].split('-')[2]);

    String? status = request['status'];
    status = DataListWithDateAndCategoryFilterVars.getStatusLabel(
        status == 'CANCELLED' ? status : dt['status']);

    if (startDayDate != null) {
      startDayDate =
          startDayDate[0] == '0' ? startDayDate.substring(1) : startDayDate;
    }

    return DataListWithDateAndCategoryFilterRowModel(
      title: employee['pegawaiNama'] ?? 'Pegawai tidak diketahui',
      subtitle1: dispensation['type'] == 'Harian'
          ? request['startDate'] != null && request['endDate'] != null
              ? '${startDayDate != null ? '$startDayDate-' : ''}${getCurrentDate(date: request['endDate'] is String ? DateTime.parse(request['endDate']) : null).split(', ')[1]}'
              : 'Tanggal belum diset'
          : request['date'] is String
              ? getCurrentDate(date: DateTime.parse(request['date']))
                  .split(', ')[1]
              : 'Tanggal belum diset',
      subtitle2: dispensation['name'] ?? "Pengajuan tidak diketahui",
      subtitle2Iconify: 'tabler:edit',
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () =>
          Get.toNamed("${RouteKeys().dispensation}/${dt['id']}/approval"),
    );
  }
}
