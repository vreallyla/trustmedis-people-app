import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_model.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/leave/leave_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveDataList extends StatefulWidget {
  const LeaveDataList({super.key});

  @override
  State<LeaveDataList> createState() => _LeaveDataListState();
}

class _LeaveDataListState extends State<LeaveDataList> {
  final c = Get.find<LeaveController>();

  @override
  Widget build(BuildContext context) {
    Map<String, dynamic> onFilters(
        DataListWithDateAndCategoryFilterModel data) {
      return {};
    }

    DataListWithDateAndCategoryFilterRowModel onRow(
        i, Map<String, dynamic> dt) {
      return DataListWithDateAndCategoryFilterRowModel(
        title: "${LeaveVars.title} ${i + 1}",
        subtitle1: 'Sabtu, 20 Juli 2024',
        subtitle2: "${Random().nextInt(6) + 1} Jam",
        iconifyLeft: 'tabler:clock-hour-9-filled',
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        statusValue: dt['status'],
      );
    }

    return DataListWithDateAndCategoryFilter(
      title: 'Daftar ${LeaveVars.title}',
      onFilters: onFilters,
      onRow: onRow,
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      categoryOpts: DataListWithDateAndCategoryFilterVars.categoryOpts,
    );
  }
}
