import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';

import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/notification_old/notification_controller.dart';
import 'package:trustmedis_careezy/modules/notification_old/widgets/notification_filter_basic.dart';
import 'package:trustmedis_careezy/modules/notification_old/widgets/notification_list.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // init state management (unused)
    final _ = [Get.put(NotificationController())];

    return ScafoldMain(
      title: 'Notification',
      backEvent: () => Get.offAllNamed(RouteKeys().main),
      header: const NotificationFilterBasic(),
      child: const SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: MSpacing(
          symmetric: MSpacingType.horizontal,
          level: SpacingLevel.l2,
          child: NotificationList(),
        ),
      ),
    );
  }
}
