import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/notification/notification_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class NotificationRow extends StatelessWidget {
  const NotificationRow({super.key, required this.rowData});

  final NotificationModel rowData;

  @override
  Widget build(BuildContext context) {
    return MSpacingSide(
      bottomLevel: SpacingLevel.l2,
      child: CardPlain(
        child: ButtonCard(
          onPressed: () {
            if (rowData.type == NotificationEnum.others) {
              return ErrorHelpers().toComingSoon();
            }

            if (rowData.type == NotificationEnum.announcement) {
              Get.toNamed(
                RouteKeys().announceDetails.replaceFirst(':id', rowData.id),
              );
            } else if (rowData.onDirect != null) {
              return rowData.onDirect!();
            } else {
              Get.toNamed(RouteKeys().main,
                  arguments: {'isFocusAttendCard': true});
            }
          },
          level: ButtonCardLevel.sm,
          removePaddingBottom: true,
          title: rowData.title,
          subtitle: rowData.subtitle,
          imageType: rowData.type == NotificationEnum.announcement
              ? (rowData.icon != null &&
                      rowData.icon?.startsWith('http') == true
                  ? ButtonCardType.network
                  : ButtonCardType.assetImage)
              : ButtonCardType.iconify,
          imageUrl: rowData.icon ?? 'tabler:brand-unity',
          imageColor: rowData.iconColor ?? MColors.grey.l6,
          imageBg: rowData.iconBgColor ?? MColors.grey.l2,
        ),
      ),
    );
  }
}
