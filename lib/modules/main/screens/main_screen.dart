import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_vars.dart';
import 'package:trustmedis_careezy/modules/main/widgets/main_menu_bar.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  final controller = Get.find<MainController>();
  final storage = StorageController();

  static const TextStyle optionStyle =
      TextStyle(fontSize: 30, fontWeight: FontWeight.bold);

  @override
  void initState() {
    Logger().error(storage.getFcmCredentials(), title: 'fcm key');
    super.initState();
    changeTab();
  }

  void changeTab() async {
    // if (controller.menuKey.value != null) return;

    final tab = Get.parameters['tab'];

    String key = MainVars.tHome;

    if (tab is String) {
      key = tab;
    }

    controller.updateMenuKey(key);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.white, // background status bar
        statusBarIconBrightness: Brightness.dark, // Android: icon/jam hitam
        statusBarBrightness:
            Brightness.light, // iOS: icon/jam gelap (lihat catatan)
      ),
      child: Scaffold(
        backgroundColor: MColors.grey.l1,
        body: SafeArea(
          top: false,
          bottom: Platform.isAndroid,
          child: Obx(() => controller.widgetContent()),
        ),
        bottomNavigationBar: SafeArea(
          bottom: Platform.isAndroid,
          child: const MainMenuBar(),
        ),
      ),
    );
  }
}
