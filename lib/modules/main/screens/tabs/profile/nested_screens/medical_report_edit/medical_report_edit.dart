import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/combobox/input_combobox.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/medical_report/medical_report_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/medical_report_edit/medical_report_edit_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class MedicalRecordEditScreen extends StatelessWidget {
  const MedicalRecordEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MedicalReportEditController());

    final String kBlood = MedicalReportVars.kBlood;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, _) {
        if (didPop) {
          return;
        }
        controller.closeScreen();
      },
      child: ScafoldMain(
        title: 'Edit Medical Report',
        backEvent: () => Get.offAndToNamed(RouteKeys().medicalReportPreview),
        child: MSpacing(
          level: SpacingLevel.l2,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Obx(
                    () => Skeletonizer(
                      enabled: controller.loadingPrev(),
                      child: Column(
                        children: [
                          // START: INPUT COMBOBOX
                          InputComboBox(
                            label: 'Blood',
                            rules: const [InputComboBoxRules.required],
                            name: kBlood,
                            isSmall: true,
                            placeholder: 'pilih',
                            formHelpers: controller.formHelpers,
                            values: controller.formHelpers
                                .getComboBoxValues(kBlood),
                            data: controller.geBloodOpts(),
                          ),
                          // END: INPUT COMBOBOX
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Obx(
                () => ButtonPrimary(
                  textButton: 'Save Changes',
                  isLoading: controller.loadingSubmit(),
                  width: double.infinity,
                  onPressed: controller.onSubmit,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
