import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_overtime_query.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeRequestDataList extends StatefulWidget {
  const OvertimeRequestDataList({super.key});

  @override
  State<OvertimeRequestDataList> createState() =>
      _OvertimeRequestDataListState();
}

class _OvertimeRequestDataListState extends State<OvertimeRequestDataList> {
  final c = Get.find<OvertimeDataController>();

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar ${OvertimeVars.title}',
        switchReloadData:
            c.actAs.value == OverTimeRoleEnum.requester.toString(),
        noData: CardNoDataModel(
          title: 'Tidak Ada Lembur',
          subtitle: 'Tidak ada lembur di bulan ini.',
          btnText: 'Buat Lembur',
          withBtn: true,
          btnWidth: 216,
          onClickBtn: () => Get.toNamed(RouteKeys().overtimeNew),
        ),
        onFilters: c.onRequestFilter,
        onRow: c.onRequestRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: ROvertimeQuery.reqList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryWithCanceledOpts,
      ),
    );
  }
}
