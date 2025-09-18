import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/approval_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/approval_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ApprovalScreen extends StatelessWidget {
  const ApprovalScreen({super.key});

  Widget selectScreen() {
    final mainC = Get.find<MainController>();

    final vars = ApprovalVars();

    List<ApprovalRoutes> data = vars.routesNested;
    int i = 0;

    for (final key in mainC.nextRouteOnMain) {
      Logger().error(key);
      final check = (i > 0 ? data[0].children : data)
          .firstWhereOrNull((dt) => dt.name == key);

      if (check != null) {
        data = [check];
      } else {
        data = [];
        break;
      }
      i += 1;
    }
    Logger().error({mainC.nextRouteOnMain, data});

    if (mainC.nextRouteOnMain.isEmpty || data.isEmpty) return approvalWidget();

    return data[0].screen;
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => selectScreen(),
    );
  }

  ScafoldMain approvalWidget() {
    final controller = Get.put(ApprovalController());

    return ScafoldMain(
        title: 'Approval',
        child: MSpacing(
          symmetric: MSpacingType.horizontal,
          level: SpacingLevel.l2,
          child: Obx(
            () => Column(children: [
              cardInfo(),
              ...controller.menuSelection(),
            ]),
          ),
        ));
  }

  Widget cardInfo() {
    final authC = Get.find<AuthCredentialController>();

    return !authC.isStaff()
        ? const SizedBox()
        : MSpacing(
            symmetric: MSpacingType.vertical,
            level: SpacingLevel.l1,
            child: CardCanvas(
              radius: 8,
              bg: MColors.primary.l0,
              child: Row(
                children: [
                  MSpacingSide(
                      rightLevel: SpacingLevel.l1,
                      child: SvgPicture.asset(Assets.cardFileCheck)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const MText(
                          text: 'Approval Employee',
                          level: MTextLevel.xs,
                          isBold: true,
                        ),
                        const MSpacingGap(
                          level: SpacingLevel.l0,
                        ),
                        MText(
                            color: typographyLightColor,
                            level: MTextLevel.xxs,
                            text:
                                'See the approval application here, starting from switch shift.')
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
  }
}
