import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';
import 'package:trustmedis_careezy/modules/main/main_vars.dart';
import 'package:trustmedis_careezy/modules/main/widgets/main_menu_bar.dart';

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
    return Scaffold(
      body: SafeArea(child: Obx(() => controller.widgetContent())),
      bottomNavigationBar: SafeArea(child: const MainMenuBar()),
    );
  }
}
