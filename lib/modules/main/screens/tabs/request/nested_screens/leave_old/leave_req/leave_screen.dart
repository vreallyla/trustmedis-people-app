import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/leave_req_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/models/leave_req_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/widgets/leave_req_filter_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/widgets/leave_req_row.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LeaveScreen extends StatefulWidget {
  const LeaveScreen({super.key});

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> {
  final c = Get.put(LeaveReqController());

  final loadingC = Get.find<LoadingController>();

  @override
  void initState() {
    c.fStatus.value = RLeaveStatusType.all;
    c.getList();
    c.filterFormHelpers
        .getButtonGroupValues(LeaveReqController.kFilterStatus)
        .value = [];
    super.initState();
  }

  List<LeaveReqRow> dataWidget() {
    return (loadingC.getVars(LoadingKeys.list)
            ? List.generate(
                8,
                (index) => LeaveReqListModel(
                  reqId: 'reqId',
                  reqDate: DateTime.now(),
                  reqStatus: RLeaveQuery.statusPending,
                ),
              )
            : c.leaveReqList)
        .map((e) => LeaveReqRow(data: e))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return RequestNestedScafold(
        title: 'Leave',
        actions: [
          ButtonIcon(
            onPressed: () => Get.bottomSheet(const LeaveReqFilterBottomSheet()),
            imgUrl: Assets.iconFilterBlack,
            hasBorder: false,
          ),
          ButtonIcon(
            onPressed: c.openCreateForm,
            imgUrl: Assets.iconPlusBlack,
            width: 46,
            hasBorder: false,
          ),
          const SizedBox(
            width: 8,
          )
        ],
        withoutPadding: true,
        withoutScroll: true,
        child: MSpacing(
          symmetric: MSpacingType.horizontal,
          level: SpacingLevel.l2,
          child: Obx(
            () => Skeletonizer(
              enabled: loadingC.getVars(LoadingKeys.list),
              child: FetchDataList(
                onRefresh: c.refreshList,
                onLoad: c.nextList,
                data: dataWidget(),
              ),
            ),
          ),
        ));
  }
}
