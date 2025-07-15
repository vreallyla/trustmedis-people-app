import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_menu_icon.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/models/button_menu_icon_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/main_vars.dart';
import 'package:trustmedis_careezy/modules/main/models/main_menu_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class MainController extends GetxController {
  final Rx<String?> menuKey = (null as String?).obs;
  final RxList<MainMenuModel> menuList = <MainMenuModel>[].obs;

  final authC = Get.find<AuthCredentialController>();

  final vars = MainVars();

  late Worker indexActiveWorker;

  final nextRouteOnMain = <String>[].obs;

  @override
  onInit() {
    indexActiveWorker = everAll(
      [menuKey, authC.vars],
      (_) {
        menuTabSelectionBasedRoles();
      },
    );
    super.onInit();
  }

  @override
  void dispose() {
    indexActiveWorker.dispose();
    super.dispose();
  }

  void updateMenuKey(String key) {
    if (menuSelection().firstWhereOrNull((element) => element.title == key) ==
        null) {
      return;
    }

    menuKey.value = key;
  }

  void removeNextRouteOnLast() {
    if (nextRouteOnMain.isEmpty) return;

    nextRouteOnMain.removeRange(
        nextRouteOnMain.length - 1, nextRouteOnMain.length);
  }

  void addNextRoute(String key) {
    nextRouteOnMain.add(key);
  }

  void addNextOnReq(String key) {
    nextRouteOnMain.value = [];
    updateMenuKey(MainVars.tRequest);
    nextRouteOnMain.add(key);
  }

  void addNextOnApproval(String key) {
    nextRouteOnMain.value = [];
    updateMenuKey(MainVars.tApproval);
    nextRouteOnMain.add(key);
  }

  List<Widget> generateShorcutMenu({
    required List<ButtonMenuIconModel> data,
    bool needBack = false,
    // gridCount = 3,
  }) {
    return data
        .mapIndexed(
          (i, e) => InkWell(
            onTap: DialogHelpers().commingSoon,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(
                    spacingList[SpacingLevel.l1_5]!,
                  ),
                  decoration: BoxDecoration(
                    color: MColors.blueIHC.l0,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(100),
                    ),
                  ),
                  child: SvgPicture.asset(
                    e.imgUrl,
                  ),
                ),
                const MSpacingGap(),
                MText(
                  text: e.title,
                  level: MTextLevel.xs,
                  color: MColors.dark.l6,
                ),
                // if (i <= gridCount)
                //   const MSpacingGap(
                //     level: SpacingLevel.l2,
                //   ),
              ],
            ),
          ),
        )
        .toList();
  }

  // TODO:: OPEN ACCESS ALL TRANSACTION
  List<ButtonMenuIcon> generateShortcutList(
      List<ButtonMenuIconModel> data, bool needBack) {
    return [];
  }

  // TODO:: OPEN TRANSACTION TAB WHEN READY
  Widget widgetContent() {
    Logger().info(menuKey.value);

    if ([MainVars.tRequest, MainVars.tApproval]
            .firstWhereOrNull((element) => element == menuKey.value) !=
        null) {
      return MainVars.menuContent[MainVars.tFeature]!;
    }
    return MainVars.menuContent[menuKey.value] ??
        const Text('screen not found!');
  }

  List<MainMenuModel> menuSelection() =>
      MainVars.menuList.map((e) => e.model).toList();

  void menuTabSelectionBasedRoles() {
    List<MainMenuModel> rep = [];

    for (var i = 0; i < menuSelection().length; i++) {
      final item = menuSelection()[i];
      item.isActive = item.title == menuKey.value;
      rep.add(item);
    }

    menuList.value = rep;
  }

  List<Widget> menuIconBtnHome({bool needBack = false}) {
    return generateShorcutMenu(data: [
      vars.btnDispensation,
      vars.btnSwitchShift,
      vars.btnOvertime,
      vars.btnOutStation,
      vars.btnLeave,
      vars.btnOthers,
    ]);
  }

  List<ButtonMenuIcon> menuIconBtnSelectionBasedRoles({bool needBack = false}) {
    // List<ButtonMenuIconModel> rep = [
    //   // vars.btnAttendance,
    //   vars.btnPermission,
    //   vars.btnLeave,
    //   vars.btnOvertime,
    // ];

    return generateShortcutList([vars.btnSwitchShift], needBack);
  }
}
