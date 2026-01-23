import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:intl/intl.dart';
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
import 'package:trustmedis_careezy/common/widgets/webviews/webview.dart';
import 'package:trustmedis_careezy/features/card_attendance/card_attendance_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class LocationBottomSheet extends StatefulWidget {
  final Function? onSubmit;

  const LocationBottomSheet({
    super.key,
    this.onSubmit,
  });

  @override
  State<LocationBottomSheet> createState() => _LocationBottomSheetState();
}

class _LocationBottomSheetState extends State<LocationBottomSheet> {
  final authC = Get.find<AuthCredentialController>();
  final c = Get.find<CardAttendanceController>();
  late final String mapUrl;

  @override
  void initState() {
    super.initState();
    // Generate URL once during initialization
    mapUrl = 'https://hcm-dev.trustmedis.net/map?lat=${(c.attendData.value.lat ?? 0).toString()}&lng=${(c.attendData.value.long ?? 0).toString()}&token=${authC.vars.value.token}';
    Logger().info('Build LocationBottomSheet: $mapUrl');
  }

  void onProgress(int progress) {
    // Logger().info({
    //   'https://hcm-dev.trustmedis.net/map?lat=${c.attendData.value.lat ?? ''}&lng=${c.attendData.value.long ?? ''}&token=${authC.vars.value.token}',
    //   progress
    // });
    if (progress >= 100) {
      c.loadingMap.value = false;
    }
  }

  @override
  void dispose() {
    c.loadingMap.value = true;
    c.attendData.value = c.attendData.value.copyWith(
      lat: null,
      long: null,
      title: null,
      details: [],
    );

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
// todo: missed send location
    Future<void> onConfirm() async {
      if (widget.onSubmit != null) widget.onSubmit!();
    }

    return ButtomSheetCavas(
      title: 'Konfirmasi Lokasi',
      height: 386,
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 180,
            child: Obx(
              () => Skeletonizer(
                enabled: c.loadingMap.value,
                child: Stack(
                  alignment: Alignment.topRight,
                  children: [
                    WebView(
                      onProgress: onProgress,
                      url: mapUrl,
                    ),
                    if (!c.loadingMap.value)
                      Padding(
                        padding: const EdgeInsets.only(top: 8, right: 8),
                        child: InkWell(
                          onTap: () async {
                            if (c.loadingMap.value) return;
                            c.loadingMap.value = true;

                            c.openConfirmAtteds(isOpenBottomSheet: false);
                            c.loadingMap.value = false;
                          },
                          child: Container(
                            width: 32,
                            height: 32,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: MColors.primary.l6,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: const IconifyIcon(
                              icon: 'tabler:reload',
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
          Obx(
            () => MSpacing(
              symmetric: MSpacingType.vertical,
              level: SpacingLevel.l2,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  MIconCircle(
                    imgUrl: c.alreadyCheckin.value
                        ? Assets.iconPinRed
                        : Assets.iconPin,
                    diameter: 40,
                    bg: c.alreadyCheckin.value
                        ? MColors.red.l1
                        : MColors.secondary.l1,
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MText(
                          text: c.attendData.value.title ?? '',
                          level: MTextLevel.sm,
                          isBold: true,
                        ),

                        // START: DETAIL
                        ...c.attendData.value.details.map(
                          (e) => RichText(
                            overflow: TextOverflow.ellipsis,
                            text: TextSpan(
                              text: 'Kurang ',
                              style:
                                  DefaultTextStyle.of(context).style.copyWith(
                                        color: typographyLightMoreColor,
                                        fontSize: 14,
                                      ),
                              children: <TextSpan>[
                                TextSpan(
                                  text:
                                      '${NumberFormat("#,##0.00", "id_ID").format(e.radiusDistances > 500 ? e.radiusDistances / 1000 : e.radiusDistances)} ${e.radiusDistances > 500 ? 'km' : 'm'} ',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const TextSpan(
                                  text: 'dari radius ',
                                ),
                                TextSpan(
                                  text: e.unitRadius,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        // END: DETAIL
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),

          // START: GAP
          const MSpacingGap(
            level: SpacingLevel.l2,
          ),
          // END: GAP

          Obx(
            () => ButtonPrimary(
              isDanger: c.alreadyCheckin.value,
              textButton: c.alreadyCheckin.value ? 'Keluar' : 'Masuk',
              onPressed: onConfirm,
              width: double.infinity,
              isDisabled: c.loadingMap.value,
            ),
          )
        ],
      ),
    );
  }
}
