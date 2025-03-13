import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class HomeMenuBox extends StatelessWidget {
  const HomeMenuBox({super.key});

  @override
  Widget build(BuildContext context) {
    final mainC = Get.find<MainController>();

    List<Widget> getMenuOpts() {
      return mainC
          .menuIconBtnSelectionBasedRoles()
          .map((el) => MSpacingSide(rightLevel: SpacingLevel.l3, child: el))
          .toList();
    }

    return Stack(
      children: [
        Container(
          color: MColors.blueIHC.l8,
          width: double.infinity,
          height: 25,
        ),
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: Colors.white),
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(20.0),
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: MSpacing(
              level: SpacingLevel.l2,
              child: Obx(
                () => mainC.authC.isStaff()
                    ? const SizedBox()
                    : Row(
                        children: getMenuOpts(),
                      ),
              ),
            ),
          ),
        )
      ],
    );
  }
}
