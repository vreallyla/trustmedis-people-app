import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/models/shift_switch_accept_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/shift_switch_accept_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/widgets/shift_switch_accept_row.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/widgets/shift_switch_accept_tab_header.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ShiftSwitchAcceptScreen extends StatefulWidget {
  const ShiftSwitchAcceptScreen({super.key});

  @override
  State<ShiftSwitchAcceptScreen> createState() =>
      _ShiftSwitchAcceptScreenState();
}

class _ShiftSwitchAcceptScreenState extends State<ShiftSwitchAcceptScreen> {
  final c = Get.put(ShiftSwitchAcceptController());
  final loadingC = Get.find<LoadingController>();

  @override
  void initState() {
    c.tabActive.value = RShiftQuery.statusPending;

    c.getList();
    super.initState();
  }

  List<ShiftSwitchAcceptRow> dataWidget() {
    return (loadingC.getVars(LoadingKeys.list)
            ? List.generate(
                8,
                (index) => ShiftSwitchAcceptListModel(
                  receiveId: "1111",
                  shiftId: "1111",
                  receiveDate: DateTime.now(),
                ),
              )
            : c.switchShiftReceiveList)
        .map((e) => ShiftSwitchAcceptRow(data: e))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return RequestNestedScafold(
      title: 'Accept Shift',
      withoutScroll: true,
      withoutPadding: true,
      header: const ShiftSwitchAcceptTabHeader(),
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
    );
  }
}
