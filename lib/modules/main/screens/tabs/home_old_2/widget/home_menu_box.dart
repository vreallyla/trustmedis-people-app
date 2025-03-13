import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';

class HomeMenuBox extends StatelessWidget {
  const HomeMenuBox({super.key});

  @override
  Widget build(BuildContext context) {
    final mainC = Get.find<MainController>();

    final menuIcon = mainC.menuIconBtnHome().slices(3).toList();

    return Column(
      children: [
        CardCanvas(
          radius: spacingList[SpacingLevel.l1]!,
          child: Column(children: [
            Row(
              children: menuIcon[0]
                  .map((e) => Expanded(
                        child: e,
                      ))
                  .toList(),
            ),

            // START GAP ---------------------------------------------
            const MSpacingGap(
              level: SpacingLevel.l2,
            ),
            // END GAP -----------------------------------------------

            Row(
              children: menuIcon[1]
                  .map((e) => Expanded(
                        child: e,
                      ))
                  .toList(),
            ),
          ]),
        ),
      ],
    );
  }
}
