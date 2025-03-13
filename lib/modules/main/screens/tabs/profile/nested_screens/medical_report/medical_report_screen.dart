import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text_input_preview.dart';

import 'package:trustmedis_careezy/modules/main/main_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/medical_report/medical_report_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MedicalReportScreen extends StatefulWidget {
  const MedicalReportScreen({super.key});

  @override
  State<MedicalReportScreen> createState() => _MedicalReportScreenState();
}

class _MedicalReportScreenState extends State<MedicalReportScreen> {
  final GlobalKey<RefreshIndicatorState> _refreshIndicatorKey =
      GlobalKey<RefreshIndicatorState>();

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MedicalReportController());

    return ScafoldMain(
      title: 'Detail Medical Report',
      backEvent: () => Get.offAllNamed(RouteKeys().main,
          parameters: {'tab': MainVars.tProfile}),
      child: MSpacing(
        level: SpacingLevel.l2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: RefreshIndicator(
                  key: _refreshIndicatorKey,
                  onRefresh: controller.getProfiles,
                  child: Obx(
                    () => ListView.builder(
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        itemCount: controller.vars.value.data.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Obx(
                            () => Skeletonizer(
                              enabled: controller.isLoading(),
                              child: MTextInputPreview(
                                label: controller.vars.value.data[index].label,
                                value: !controller.isLoading()
                                    ? controller.vars.value.data[index].value ??
                                        ''
                                    : 'loading holder space line',
                              ),
                            ),
                          );
                        }),
                  ),
                ),
              ),
            ),
            ButtonPrimary(
              textButton: 'Edit Medical Report',
              onPressed: controller.onEdit,
              width: double.infinity,
            )
          ],
        ),
      ),
    );
  }
}
