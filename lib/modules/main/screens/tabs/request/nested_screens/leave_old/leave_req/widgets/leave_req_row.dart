import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/constants/loading_keys.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';
import 'package:simfonia_hcis/common/controllers/loading_controller.dart';
import 'package:simfonia_hcis/common/widgets/badge/badge_basic.dart';
import 'package:simfonia_hcis/common/widgets/badge/badget_basic_model.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_card.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_side.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/models/leave_req_list_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/request/nested_screens/leave_old/leave_req/models/leave_req_tab_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';
import 'package:intl/intl.dart';

class LeaveReqRow extends StatelessWidget {
  const LeaveReqRow({super.key, required this.data});

  final LeaveReqListModel data;

  @override
  Widget build(BuildContext context) {
    final loadingC = Get.find<LoadingController>();

    BadgeBasicModel getStatus() =>
        LeaveReqTabModel.getTabWidget(data.reqStatus);

    void onClick() {
      // handdle: open detail while data still loading
      if (loadingC.getVars(LoadingKeys.list)) return;

      Get.toNamed('${RouteKeys().tLeaveReqDetail}/${data.reqId}');
    }

    return InkWell(
      onTap: onClick,
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Expanded(
          child: MSpacing(
            symmetric: MSpacingType.vertical,
            level: SpacingLevel.l2,
            child: ButtonCard(
              imageUrl: Assets.iconprofileBlue,
              imageBg: MColors.blue.l0,
              removePaddingBottom: true,
              title: data.leaveType ?? 'Leave Assignment',
              subtitle: DateFormat.yMMMMEEEEd().format(data.reqDate),
              imageType: ButtonCardType.assetSvg,
            ),
          ),
        ),
        const MSpacingGap(
          symmetric: MSpacingType.horizontal,
          level: SpacingLevel.l2,
        ),
        MSpacingSide(
          topLevel: SpacingLevel.l2,
          child: BadgeBasic(
            text: getStatus().text,
            imgUrl: getStatus().imgUrl,
            bgColor: getStatus().bgColor,
            textColor: getStatus().textColor,
          ),
        )
      ]),
    );
  }
}
