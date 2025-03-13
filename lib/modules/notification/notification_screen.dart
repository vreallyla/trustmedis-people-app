import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:trustmedis_careezy/common/widgets/layouts/scafold_transaction.dart';
import 'package:trustmedis_careezy/modules/notification/notification_controller.dart';
import 'package:trustmedis_careezy/modules/notification/notification_vars.dart';
import 'package:trustmedis_careezy/modules/notification/widgets/notification_filter_basic.dart';
import 'package:trustmedis_careezy/modules/notification/widgets/notification_list.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // init state management (unused)
    final _ = [Get.put(NotificationController())];

    return ScaffoldTransaction(
      withScroll: false,
      withoutPaddingVertical: true,
      title: NotificationVars.title,
      child: const Column(
        children: [
          NotificationFilterBasic(),
          Expanded(
            child: NotificationList(),
          ),
        ],
      ),
    );
  }
}
