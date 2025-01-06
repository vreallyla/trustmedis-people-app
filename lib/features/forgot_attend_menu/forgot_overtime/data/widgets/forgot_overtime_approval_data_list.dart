import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/queries/transactions/requests/r_forgot_overtime_query.dart';
import 'package:simfonia_hcis/common/widgets/cards/models/card_no_data_model.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter.dart';
import 'package:simfonia_hcis/features/data_list_with_date_n_category_filter/data_list_with_date_n_category_filter_vars.dart';
import 'package:simfonia_hcis/features/forgot_attend_menu/forgot_overtime/data/forgot_overtime_data_controller.dart';
import 'package:simfonia_hcis/features/forgot_attend_menu/forgot_overtime/forgot_overtime_vars.dart';

class ForgotOvertimeApproverDataList extends StatefulWidget {
  const ForgotOvertimeApproverDataList({super.key});

  @override
  State<ForgotOvertimeApproverDataList> createState() =>
      _ForgotOvertimeApproverDataListState();
}

class _ForgotOvertimeApproverDataListState
    extends State<ForgotOvertimeApproverDataList> {
  final c = Get.find<ForgotOvertimeDataController>();

  @override
  Widget build(BuildContext context) {
    final String title = ForgotOvertimeVars.title;
    return Obx(
      () => DataListWithDateAndCategoryFilter(
        title: 'Daftar $title',
        switchReloadData:
            c.tabActive.value == ForgotOvertimeTabEnum.requester.toString(),
        noData: CardNoDataModel(
          title: "Tidak Ada lupa absensi",
          subtitle: 'Muat ulang untuk melihat lupa absensi',
          btnText: 'Muat Ulang',
          withBtn: true,
          btnWidth: 216,
          imageAsset: Assets.infoNoDataForgotAttend,
        ),
        onFilters: c.onApprovalFilter,
        onRow: c.onApprovalRow,
        initCategoryValue: c.listCategory.value,
        initGroupMonthYear: c.groupMonthYear.value,
        queryGraphQL: RForgotOvertimeQuery.approvalList,
        statusOpts: DataListWithDateAndCategoryFilterVars.statusOpts,
        categoryOpts: DataListWithDateAndCategoryFilterVars.categoryOpts,
      ),
    );
  }
}
