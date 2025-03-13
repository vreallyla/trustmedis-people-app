import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/queries/transactions/requests/r_leave_query_old.dart';
import 'package:trustmedis_careezy/common/utils/string_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/models/leave_approval_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/nested_screens/leave_approval/leave_approval_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:intl/intl.dart';

class LeaveApprovalRow extends StatelessWidget {
  const LeaveApprovalRow({super.key, required this.data});

  final LeaveApprovalListModel data;

  @override
  Widget build(BuildContext context) {
    final loadingC = Get.find<LoadingController>();
    final c = Get.find<LeaveApprovalController>();

    void onDetails() async {
      // handdle: open detail while data still loading
      if (loadingC.getVars(LoadingKeys.list)) return;

      final fetch = await Get.toNamed(
          '${RouteKeys().tLeaveApproval}?leaveId=${data.leaveId}&approvalId=${data.receiveId}');

      if (fetch is String && fetch == RLeaveQuery.statusApproved) {
        c.changeTab(RLeaveQuery.statusApproved);
      } else if (fetch is String && fetch == RLeaveQuery.statusRejected) {
        c.changeTab(RLeaveQuery.statusRejected);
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
        title: data.typeName,
        subtitle:
            "${StringHelpers.parseDays(data.calcDays)}, ${DateFormat.yMMMMEEEEd().format(data.receiveDate)}",
        imageType: ButtonCardType.assetSvg,
        removePaddingBottom: true,
      ),
    );
  }
}
