import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query.dart';

import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/leave_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveApproverDataList extends StatefulWidget {
  const LeaveApproverDataList({super.key});

  @override
  State<LeaveApproverDataList> createState() => _LeaveApproverDataListState();
}

class _LeaveApproverDataListState extends State<LeaveApproverDataList> {
  final c = Get.find<LeaveDataController>();

  @override
  Widget build(BuildContext context) {
    final String title = LeaveVars.title;
    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == LeaveTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada $title",
          subtitle: 'Muat ulang untuk melihat $title',
          btnText: 'Muat Ulang',
          withBtn: true,
          btnWidth: 216,
          imageAsset: Assets.infoNoDataLeave,
        ),
        onFilters: c.onApprovalFilter,
        onRow: c.onApprovalRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RLeaveQuery.approvalList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryWithCanceledOpts,
      ),
    );
  }
}
