import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_vars.dart';
import 'package:trustmedis_careezy/modules/main/widgets/menu_icon.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class MainMenuBar extends StatefulWidget {
  const MainMenuBar({super.key});

  @override
  State<MainMenuBar> createState() => _MainMenuBarState();
}

class _MainMenuBarState extends State<MainMenuBar> {
  final mainC = Get.find<MainController>();

  List<Widget> menuBtns() {
    List<Widget> resp = [];

    for (var i = 0; i < mainC.menuList.length; i++) {
      final item = mainC.menuList[i];

      resp.add(TextButton(
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero, // Set padding to 0
        ),
        onPressed: () {
          if ([MainVars.tRequest, MainVars.tApproval, MainVars.tFeature]
                  .firstWhereOrNull((element) => element == item.title) !=
              null) {
            ErrorHelpers().toComingSoon();
            return;
          }
          // reset next route on main
          mainC.nextRouteOnMain.value = [];
          mainC.updateMenuKey(item.title);
        },
        child: MenuIcon(
          title: item.title,
          imgIcon: item.imgIcon,
          imgIconActive: item.imgIconActive,
          isActive: item.isActive ?? false,
        ),
      ));
    }

    return [
      ...resp.slices(2).toList()[0],
      InkWell(
        onTap: ErrorHelpers().toComingSoon,
        child: Container(
          width: spacingList[SpacingLevel.l6],
          height: spacingList[SpacingLevel.l6],
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            border: Border.all(
              color: MColors.primary.l4,
              width: 4,
            ),
            shape: BoxShape.circle,
            color: MColors.primary.l6,
          ),
          child: const IconifyIcon(
            icon: 'octicon:plus-16',
            color: Colors.white,
          ),
        ),
      ),
      ...resp.slices(2).toList()[1],
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
        notchMargin: 0,
        shape: const CircularNotchedRectangle(),
        color: Colors.white,
        surfaceTintColor: Colors.transparent,
        padding: EdgeInsets.zero,
        child: Obx(
          () => Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            mainAxisSize: MainAxisSize.max,
            children: menuBtns(),
          ),
        ));
  }
}
