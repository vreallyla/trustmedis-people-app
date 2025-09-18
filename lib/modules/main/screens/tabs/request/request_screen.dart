import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/request_vars.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class RequestScreen extends StatelessWidget {
  const RequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mainC = Get.find<MainController>();

    final vars = RequestVars();

    Widget requestWidget = ScafoldMain(
        title: 'Request',
        child: MSpacing(
          symmetric: MSpacingType.horizontal,
          level: SpacingLevel.l2,
          child: Column(
            children: [
              ButtonCard(
                imageUrl: Assets.approvalMenuPermission,
                title: 'Permission',
                imageBg: MColors.blue.l0,
                imageType: ButtonCardType.assetSvg,
                hasHr: true,
                hasChevron: true,
                onPressed: () {
                  mainC.addNextRoute(RequestVars.kPermission);
                },
              ),
              ButtonCard(
                imageUrl: Assets.approvalMenuLeave,
                title: 'Leave',
                imageBg: MColors.secondary.l1,
                imageType: ButtonCardType.assetSvg,
                hasHr: true,
                hasChevron: true,
                onPressed: () {
                  mainC.addNextRoute(RequestVars.kLeave);
                },
              ),
              ButtonCard(
                imageUrl: Assets.approvalOvertime,
                title: 'Overtime',
                imageBg: MColors.violet.l0,
                imageType: ButtonCardType.assetSvg,
                hasHr: true,
                hasChevron: true,
                onPressed: () {
                  mainC.addNextRoute(RequestVars.kOvertime);
                },
              ),
              ButtonCard(
                imageUrl: Assets.approvalShift,
                title: 'Shift',
                imageBg: MColors.orange.l0,
                imageType: ButtonCardType.assetSvg,
                hasHr: true,
                hasChevron: true,
                onPressed: () {
                  mainC.addNextRoute(RequestVars.kShift);
                },
              ),
            ],
          ),
        ));

    Widget selectScreen() {
      List<RequestRoutes> data = vars.routesNested;
      int i = 0;

      for (final key in mainC.nextRouteOnMain) {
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

      if (mainC.nextRouteOnMain.isEmpty || data.isEmpty) return requestWidget;

      return data[0].screen;
    }

    return Obx(() => selectScreen());
  }
}
