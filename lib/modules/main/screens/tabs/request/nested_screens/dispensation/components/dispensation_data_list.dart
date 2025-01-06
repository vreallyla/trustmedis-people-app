import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_model.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationDataList extends StatelessWidget {
  const DispensationDataList({super.key});

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<DispensationController>();
    Map<String, dynamic> onFilters(
        DataListWithDateAndCategoryFilterModel data) {
      return {};
    }

    DataListWithDateAndCategoryFilterRowModel onRow(
        i, Map<String, dynamic> dt) {
      return DataListWithDateAndCategoryFilterRowModel(
        title: "Dispensasi ${i + 1}",
        subtitle1: 'Sabtu, 20 Juli 2024',
        subtitle2: "${Random().nextInt(6) + 1} Jam",
        iconifyLeft: 'tabler:clock-hour-9-filled',
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        statusValue: dt['status'],
      );
    }

    return DataListWithDateAndCategoryFilter(
      title: 'Daftar ${DispensationVars.title}',
      onFilters: onFilters,
      onRow: onRow,
      statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
      categoryOpts: DataListWithDateAndCategoryFilterVars.categoryOpts,
    );
  }
}
