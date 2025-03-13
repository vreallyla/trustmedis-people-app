import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_forgot_attend_query.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/data/forgot_attend_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/forgot_attend_vars.dart';

class ForgotAttendApproverDataList extends StatefulWidget {
  const ForgotAttendApproverDataList({super.key});

  @override
  State<ForgotAttendApproverDataList> createState() =>
      _ForgotAttendApproverDataListState();
}

class _ForgotAttendApproverDataListState
    extends State<ForgotAttendApproverDataList> {
  final c = Get.find<ForgotAttendDataController>();

  @override
  Widget build(BuildContext context) {
    final String title = ForgotAttendVars.title;
    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == ForgotAttendTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada $title",
          subtitle: 'Muat ulang untuk melihat $title',
          btnText: 'Muat Ulang',
          withBtn: true,
          btnWidth: 216,
          imageAsset: Assets.infoNoDataForgotPassword,
        ),
        onFilters: c.onApprovalFilter,
        onRow: c.onApprovalRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RForgotAttendQuery.approvalList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryOpts,
      ),
    );
  }
}
