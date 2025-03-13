import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/approval/approval_vars.dart';

class ApprovalController extends GetxController {
  final authC = Get.find<AuthCredentialController>();

  late Worker indexActiveWorker;

  @override
  void dispose() {
    indexActiveWorker.dispose();
    super.dispose();
  }

  List<Widget> menuSelection() =>
      ApprovalVars().menuList().map((e) => e.buttonWidget).toList();
}
