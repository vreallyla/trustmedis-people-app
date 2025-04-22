import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/data/leave_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave/leave_vars.dart';

class LeaveRequestDataList extends StatefulWidget {
  const LeaveRequestDataList({super.key});

  @override
  State<LeaveRequestDataList> createState() => _LeaveRequestDataListState();
}

class _LeaveRequestDataListState extends State<LeaveRequestDataList> {
  final c = Get.find<LeaveDataController>();

  @override
  Widget build(BuildContext context) {
    final title = LeaveVars.title;

    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == LeaveTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada $title",
          imageAsset: Assets.infoNoDataLeave,
          subtitle: 'Tidak ada $title di bulan ini.',
          btnText: 'Buat $title',
          withBtn: true,
          btnWidth: 216,
          onClickBtn: () => Get.toNamed(RouteKeys().leaveNew),
        ),
        onFilters: c.onRequestFilter,
        onRow: c.onRequestRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RLeaveQuery.reqList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryWithCanceledOpts,
      ),
    );
  }
}
