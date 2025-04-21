import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_dispensation_query.dart';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/data/dispensation_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/dispensation/dispensation_vars.dart';

class DispensationApproverDataList extends StatefulWidget {
  const DispensationApproverDataList({super.key});

  @override
  State<DispensationApproverDataList> createState() =>
      _DispensationApproverDataListState();
}

class _DispensationApproverDataListState
    extends State<DispensationApproverDataList> {
  final c = Get.find<DispensationDataController>();

  @override
  Widget build(BuildContext context) {
    final String title = DispensationVars.title;
    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == DispensationTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada $title",
          subtitle: 'Muat ulang untuk melihat $title',
          btnText: 'Muat Ulang',
          withBtn: true,
          btnWidth: 216,
          imageAsset: Assets.infoNoDataDispensation,
        ),
        onFilters: c.onApprovalFilter,
        onRow: c.onApprovalRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RDispensationQuery.approvalList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryWithCanceledOpts,
      ),
    );
  }
}
