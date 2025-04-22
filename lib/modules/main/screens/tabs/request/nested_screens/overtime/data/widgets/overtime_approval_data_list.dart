import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_overtime_query.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/data/overtime_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/overtime/overtime_vars.dart';

class OvertimeApproverDataList extends StatefulWidget {
  const OvertimeApproverDataList({super.key});

  @override
  State<OvertimeApproverDataList> createState() =>
      _OvertimeApproverDataListState();
}

class _OvertimeApproverDataListState extends State<OvertimeApproverDataList> {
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
          subtitle: 'Muat ulang untuk melihat pengajuan.',
          btnText: 'Muat Ulang',
          withBtn: true,
          btnWidth: 216,
        ),
        onFilters: c.onApprovalFilter,
        onRow: c.onApprovalRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: ROvertimeQuery.approveList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryWithCanceledOpts,
      ),
    );
  }
}
