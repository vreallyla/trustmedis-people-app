import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/constants/routes_keys.dart';
import 'package:simfonia_hcis/common/widgets/buttons/button_card.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/approval/nested_screens/permission_assign/permission_assign_vars.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/approval/nested_screens/permission_assign/permission_assign_controller.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/approval/nested_screens/permission_assign/widgets/permission_assign_tab_header.dart';

import 'package:simfonia_hcis/modules/main/screens/tabs/request/widgets/request_nested_scafold.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

class PermissionAssignScreen extends StatelessWidget {
  const PermissionAssignScreen({super.key});

  List<MSpacing> dataWidget() {
    return PermissionAssignVars.data
        .map((e) => MSpacing(
              level: SpacingLevel.l2,
              child: ButtonCard(
                onPressed: () =>
                    Get.toNamed('${RouteKeys().tPermissionAssign}/akjshd'),
                imageUrl: Assets.iconprofileBlue,
                imageBg: MColors.blue.l0,
                title: e.title,
                subtitle: e.subtitle,
                imageType: ButtonCardType.assetSvg,
                removePaddingBottom: true,
              ),
            ))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.put(PermissionAssignController());

    return RequestNestedScafold(
        title: 'Accept Shift',
        withoutPadding: true,
        header: const PermissionAssignTabHeader(),
        child: Column(
          children: [
            const SizedBox(
              height: 16,
            ),
            ...dataWidget()
          ],
        ));
  }
}
