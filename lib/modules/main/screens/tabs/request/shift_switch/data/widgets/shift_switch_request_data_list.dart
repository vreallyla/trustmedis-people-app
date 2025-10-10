import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_switch_query.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_no_data_model.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:trustmedis_careezy/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/data/shift_switch_data_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/shift_switch/shift_switch_vars.dart';

class ShiftSwitchRequestDataList extends StatefulWidget {
  const ShiftSwitchRequestDataList({super.key});

  @override
  State<ShiftSwitchRequestDataList> createState() =>
      _ShiftSwitchRequestDataListState();
}

class _ShiftSwitchRequestDataListState
    extends State<ShiftSwitchRequestDataList> {
  final c = Get.find<ShiftSwitchDataController>();

  @override
  Widget build(BuildContext context) {
    final title = ShiftSwitchVars.title;

    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == ShiftSwitchTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada $title",
          imageAsset: Assets.infoNoDataForgotAttend,
          subtitle: 'Tidak ada $title di bulan ini.',
          btnText: 'Buat $title',
          withBtn: true,
          btnWidth: 216,
          onClickBtn: () => Get.toNamed(RouteKeys().shiftSwitchNew),
        ),
        onFilters: c.onRequestFilter,
        onRow: c.onRequestRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RShiftSwitchQuery.reqList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts:
            DataListWithDateAndCategoryFilterVars.categoryWithCanceledOpts,
      ),
    );
  }
}
