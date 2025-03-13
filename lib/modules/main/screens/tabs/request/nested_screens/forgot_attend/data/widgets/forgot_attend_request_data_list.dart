import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_forgot_attend_query.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/data/forgot_attend_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/forgot_attend/forgot_attend_vars.dart';

class ForgotAttendRequestDataList extends StatefulWidget {
  const ForgotAttendRequestDataList({super.key});

  @override
  State<ForgotAttendRequestDataList> createState() =>
      _ForgotAttendRequestDataListState();
}

class _ForgotAttendRequestDataListState
    extends State<ForgotAttendRequestDataList> {
  final c = Get.find<ForgotAttendDataController>();

  @override
  Widget build(BuildContext context) {
    final title = ForgotAttendVars.title;

    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == ForgotAttendTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada $title",
          imageAsset: Assets.infoNoDataForgotPassword,
          subtitle: 'Tidak ada $title di bulan ini.',
          btnText: 'Buat $title',
          withBtn: true,
          btnWidth: 216,
          onClickBtn: () => Get.toNamed(RouteKeys().forgotAttendNew),
        ),
        onFilters: c.onRequestFilter,
        onRow: c.onRequestRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RForgotAttendQuery.reqList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryOpts,
      ),
    );
  }
}
