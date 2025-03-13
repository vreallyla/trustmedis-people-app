import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_shift_query.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/models/shift_switch_accept_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_accept/shift_switch_accept_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:intl/intl.dart';

class ShiftSwitchAcceptRow extends StatelessWidget {
  const ShiftSwitchAcceptRow({super.key, required this.data});

  final ShiftSwitchAcceptListModel data;

  @override
  Widget build(BuildContext context) {
    final loadingC = Get.find<LoadingController>();
    final c = Get.find<ShiftSwitchAcceptController>();

    void onDetails() async {
      // handdle: open detail while data still loading
      if (loadingC.getVars(LoadingKeys.list)) return;

      final fetch = await Get.toNamed(
          '${RouteKeys().tShiftSwitchAccept}?shiftId=${data.shiftId}&approvalId=${data.receiveId}&status=${c.tabActive.value}');

      if (fetch is String && fetch == RShiftQuery.statusApproved) {
        c.changeTab(RShiftQuery.statusApproved);
      } else if (fetch is String && fetch == RShiftQuery.statusRejected) {
        c.changeTab(RShiftQuery.statusRejected);
      } else {
        c.getList();
      }
    }

    return MSpacing(
      level: SpacingLevel.l2,
      child: ButtonCard(
        onPressed: onDetails,
        imageUrl:
            Assets.iconprofileBlue, // TODO:: REPLACE WITH DATA EMPLOYE PHOTO
        imageBg: MColors.blue.l0,
        title: 'Accept Shift', // TODO:: REPLACE WITH DATA EMPLOYE NAME
        subtitle: DateFormat.yMMMMEEEEd().format(data.receiveDate),
        imageType: ButtonCardType.assetSvg,
        removePaddingBottom: true,
      ),
    );
  }
}
