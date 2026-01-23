import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeDataController extends GetxController {
  final Rx<String?> listCategory =
      DataListWithDateAndCategoryFilterVars.statusRowAll.obs;
  final Rx<DateTime> groupMonthYear = DateTime.now().obs;

  final Rx<bool> canReqOvertime = false.obs;

  final params = Get.parameters;

  final actAs = (Get.parameters['approvalId'] != null)
      ? OverTimeRoleEnum.approver.toString().obs
      : OverTimeRoleEnum.requester.toString().obs;

  final switchReloadData = false.obs;

  final authC = Get.find<AuthCredentialController>();

  final gql = GraphQLHelper();

  late Worker _everTabActive;

  @override
  void onInit() {
    super.onInit();

    _everTabActive = ever(actAs, (callback) {
      listCategory.value = DataListWithDateAndCategoryFilterVars.statusRowAll;
    });
  }

  @override
  void onReady() {
    checkRole();

    super.onReady();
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
    Map vars = {};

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
            'startDate': {
              'lt': end,
            },
          },
          {
            'startDate': {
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
      title: ((dt)['overtime'] ?? {})['name'] ?? '',
      subtitle1: (dt)['startDate'] != null
          ? getCurrentDate(date: DateTime.parse((dt)['startDate']!))
          : '',
      subtitle2: "${(((dt)['totalMinute'] ?? 0) / 60).round()} Jam",
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () {
        Logger().info(
            'on redirect overtime request id: ${dt['id']} | ${RouteKeys().overtimeDetails.replaceAll(':id', dt['id'].toString())}');
        Get.toNamed(
          RouteKeys().overtimeDetails.replaceAll(':id', dt['id'].toString()),
        );
      },
    );
  }

  Map<String, dynamic> onApprovalFilter(
      DataListWithDateAndCategoryFilterModel data) {
    Map vars = {};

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
                  "overtimeRequest": {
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
                  "overtimeRequest": {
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
    final employee = ((dt['overtimeRequest'] ?? {})['employee'] ?? {});
    final request = dt['overtimeRequest'] ?? {};
    final overtime = (request['overtime'] ?? {});

    String? status = request['status'];
    status = DataListWithDateAndCategoryFilterVars.getStatusLabel(
        status == 'CANCELLED' ? status : dt['status']);

    /// Calculates the total hours between the start and end times.
    /// Updates the total hours in the form.
    String calcHoursTotal() {
      // Get the start and end dates from the form
      final DateTime? dateStartRef = request[OvertimeVars.dateStart] is String
          ? DateTime.parse(request[OvertimeVars.dateStart]!)
          : null;
      final DateTime? dateEndRef = request[OvertimeVars.dateEnd] is String
          ? DateTime.parse(request[OvertimeVars.dateEnd]!)
          : null;
      final DateTime? dateStart = dateStartRef != null
          ? DateTime(dateStartRef.year, dateStartRef.month, dateStartRef.day)
          : null;
      final DateTime? dateEnd = dateEndRef != null
          ? DateTime(dateEndRef.year, dateEndRef.month, dateEndRef.day)
          : null;

      // Get the start and end times from the form
      final TimeOfDay? startTime = request[OvertimeVars.startHour] is String
          ? parseTimeOfDay(request[OvertimeVars.startHour])
          : null;
      final TimeOfDay? endTime = request[OvertimeVars.endHour] is String
          ? parseTimeOfDay(request[OvertimeVars.endHour])
          : null;

      // If either start time or end time is null, set total hours to '0 Jam'
      if (startTime == null || endTime == null) {
        return '0 Jam';
      }

      // If start and end dates are not null and not equal, add 24 hours for each day difference
      if (dateStart != null &&
          dateEnd != null &&
          !isDateEqual(dateStart, dateEnd)) {
        final int dayDifference = dateEnd.difference(dateStart).inDays - 1;

        final double dayStartTotalHours = calculateHourDifference(
            startTime, const TimeOfDay(hour: 24, minute: 0));
        final double dayEndTotalHours = calculateHourDifference(
            const TimeOfDay(hour: 0, minute: 0), endTime);
        final int totalHours = (dayStartTotalHours + dayEndTotalHours).round();

        return '${totalHours + (dayDifference * 24)} Jam';
      } else {
        // Calculate the total hours and update the form
        final int totalHours =
            calculateRoundedHourDifference(startTime, endTime);

        return '$totalHours Jam';
      }
    }

    return DataListWithDateAndCategoryFilterRowModel(
      title: employee['pegawaiNama'] ?? '',
      subtitle1: overtime['name'] ?? '',
      subtitle2: calcHoursTotal(),
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      statusValue: status,
      onTap: () => Get.toNamed(
        RouteKeys()
            .overtimeApprovalDetails
            .replaceAll(':id', dt['id'].toString()),
      ),
    );
  }

  void checkRole() async {
    final fetch =
        await gql.run(AuthQuery.check, loadingKey: LoadingKeys.global);

    final approvalId = params['approvalId'];
    final requestId = params['requestId'];

    if (fetch == null || fetch['__typename'] != 'User') {
      Get.offNamed(RouteKeys().errorNotFound);
      return;
    }

    final employee = fetch['pegawai'] ?? {};

    canReqOvertime.value = employee['pegawaiLemburStatus'] is bool &&
        employee['pegawaiLemburStatus'];

    Future.delayed(Duration(milliseconds: 250), () {
      if (approvalId != null) {
        Get.toNamed(
            RouteKeys().overtimeApprovalDetails.replaceAll(':id', approvalId));
      } else if (requestId != null) {
        Get.toNamed(RouteKeys().overtimeDetails.replaceAll(':id', requestId));
      }
    });
  }
}
