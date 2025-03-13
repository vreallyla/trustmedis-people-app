import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';

import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/models/shift_switch_req_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/models/shift_switch_req_tab_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/shift_switch_req_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/widgets/shift_switch_req_filter_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/widgets/shift_switch_req_row.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';

class ShiftSwitchReqScreen extends StatefulWidget {
  const ShiftSwitchReqScreen({super.key});

  @override
  State<ShiftSwitchReqScreen> createState() => _ShiftSwitchReqScreenState();
}

class _ShiftSwitchReqScreenState extends State<ShiftSwitchReqScreen> {
  final c = Get.put(ShiftSwitchReqController());
  final loadingC = Get.find<LoadingController>();

  @override
  void initState() {
    c.fStatus.value = RShiftStatusType.all;
    c.getList();
    c.filterFormHelpers
        .getButtonGroupValues(ShiftSwitchReqController.kFilterStatus)
        .value = [];
    super.initState();
  }

  List<ShiftSwitchReqRow> dataWidget() {
    return (loadingC.getVars(LoadingKeys.list)
            ? List.generate(
                8,
                (index) => ShiftSwitchReqListModel(
                  reqId: 'reqId',
                  reqDate: DateTime.now(),
                  reqStatus: ShiftSwitchReqTabModel.tPending,
                ),
              )
            : c.switchShiftReqList)
        .map((e) => ShiftSwitchReqRow(data: e))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return RequestNestedScafold(
        title: 'Switch Shift',
        withoutPadding: true,
        withoutScroll: true,
        actions: [
          ButtonIcon(
            onPressed: () =>
                Get.bottomSheet(const ShiftSwitchReqFilterBottomSheet()),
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
