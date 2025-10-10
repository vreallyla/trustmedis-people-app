import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_switch_query.dart';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/shift_switch_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchApproverDataList extends StatefulWidget {
  const ShiftSwitchApproverDataList({super.key});

  @override
  State<ShiftSwitchApproverDataList> createState() =>
      _ShiftSwitchApproverDataListState();
}

class _ShiftSwitchApproverDataListState
    extends State<ShiftSwitchApproverDataList> {
  final c = Get.find<ShiftSwitchDataController>();

  @override
  Widget build(BuildContext context) {
    final String title = ShiftSwitchVars.title;
    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == ShiftSwitchTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada $title",
          subtitle: 'Muat ulang untuk melihat $title',
          btnText: 'Muat Ulang',
          withBtn: true,
          btnWidth: 216,
          imageAsset: Assets.infoNoDataForgotAttend,
        ),
        onFilters: c.onApprovalFilter,
        onRow: c.onApprovalRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RShiftSwitchQuery.approvalList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts:
            DataListWithDateAndCategoryFilterVars.categoryWithCanceledOpts,
      ),
    );
  }
}
