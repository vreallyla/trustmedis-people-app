import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/icons/m_icon_circle.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/common/widgets/webview.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home_old/home_old_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LocationBottomSheet extends StatefulWidget {
  final String checkinMap;
  final String locationTitle;
  final String locationDetail;
  // ignore: prefer_typing_uninitialized_variables
  final num latitude;
  // ignore: prefer_typing_uninitialized_variables
  final num longitude;

  const LocationBottomSheet({
    super.key,
    required this.checkinMap,
    required this.locationTitle,
    required this.locationDetail,
    required this.latitude,
    required this.longitude,
  });

  @override
  State<LocationBottomSheet> createState() => _LocationBottomSheetState();
}

class _LocationBottomSheetState extends State<LocationBottomSheet> {
  final homeC = Get.find<HomeController>();
  final authC = Get.find<AuthCredentialController>();

  bool loadingMap = true;

  void onProgress(int progress) {
    Logger().info({
      'https://hcm-dev.trustmedis.net/map?lat=${widget.latitude}&lng=${widget.longitude}&token=${authC.vars.value.token}',
      progress
    });
    if (progress >= 100) {
      homeC.loadingMap.value = false;
    }
  }

  @override
  void dispose() {
    homeC.loadingMap.value = true;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
// todo: missed send location
    Future<void> onConfirm() async {
      Get.back();

      await homeC.sendAttends(
          map: widget.checkinMap, loc: widget.locationTitle);
    }

    return ButtomSheetCavas(
      title: 'Confirm Location',
      height: 386,
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 180,
            child: Obx(
              () => Skeletonizer(
                enabled: homeC.loadingMap.value,
                child: WebView(
                    onProgress: onProgress,
                    url:
                        'https://hcm-dev.trustmedis.net/map?lat=${widget.latitude}&lng=${widget.longitude}&token=${authC.vars.value.token}'),
              ),
            ),
          ),
          MSpacing(
            symmetric: MSpacingType.vertical,
            level: SpacingLevel.l2,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MIconCircle(
                  imgUrl: Assets.iconPin,
                  diameter: 40,
                  bg: MColors.secondary.l1,
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MText(
                        text: widget.locationTitle,
                        level: MTextLevel.sm,
                        isBold: true,
                      ),
                      MText(
                        text: widget.locationDetail,
                        level: MTextLevel.xs,
                        color: typographyLightMoreColor,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          // START: GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
          ),
          // END: GAP

          ButtonPrimary(
            textButton: "Confirm Location",
            onPressed: onConfirm,
            width: double.infinity,
          )
        ],
      ),
    );
  }
}
