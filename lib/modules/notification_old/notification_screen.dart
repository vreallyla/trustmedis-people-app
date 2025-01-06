import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';

import 'package:simfonia_hcis/common/widgets/layouts/scafold_main.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/modules/notification_old/notification_controller.dart';
import 'package:simfonia_hcis/modules/notification_old/widgets/notification_filter_basic.dart';
import 'package:simfonia_hcis/modules/notification_old/widgets/notification_list.dart';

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
