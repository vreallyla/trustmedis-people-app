import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/constants/loading_keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badge_basic.dart';
import 'package:trustmedis_careezy/common/widgets/badge/badget_basic_model.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/models/shift_switch_req_list_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/nested_screens/shift/shift_switch_req/models/shift_switch_req_tab_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:intl/intl.dart';

class ShiftSwitchReqRow extends StatelessWidget {
  const ShiftSwitchReqRow({super.key, required this.data});

  final ShiftSwitchReqListModel data;

  @override
  Widget build(BuildContext context) {
    final loadingC = Get.find<LoadingController>();

    BadgeBasicModel getStatus() =>
        ShiftSwitchReqTabModel.getTabWidget(data.reqStatus);

    void onClick() {
      // handdle: open detail while data still loading
      if (loadingC.getVars(LoadingKeys.list)) return;

      Get.toNamed('${RouteKeys().tShiftSwitchReqDetail}?id=${data.reqId}');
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
              title: 'Shift Switch',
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
