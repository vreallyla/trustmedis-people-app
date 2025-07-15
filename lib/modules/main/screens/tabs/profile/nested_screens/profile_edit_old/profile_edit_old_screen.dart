import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/forms/date/input_date.dart';
import 'package:trustmedis_careezy/common/widgets/forms/input_text.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit_old/profile_edit_old_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_preview_old/profile_preview_vars.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileEditOldScreen extends StatefulWidget {
  const ProfileEditOldScreen({super.key});

  @override
  State<ProfileEditOldScreen> createState() => _ProfileEditOldScreenState();
}

class _ProfileEditOldScreenState extends State<ProfileEditOldScreen> {
  final controller = Get.put(ProfileEditOldController());

  final kEmployeeNumb = ProfilePreviewVars.kEmployeNumb;
  final kName = ProfilePreviewVars.kName;
  final kDob = ProfilePreviewVars.kDateofBirth;
  final kAge = ProfilePreviewVars.kAge;
  final kPhoneNumb = ProfilePreviewVars.kPhoneNumber;
  final kEmail = ProfilePreviewVars.kEmail;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ProfileEditOldController>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, _) {
        if (didPop) {
          return;
        }
        controller.closeScreen();
      },
      child: ScafoldMain(
        title: 'Edit Profile',
        backEvent: controller.closeScreen,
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
                          // START: EMPLOYEE NUMB
                          InputText(
                            rules: const [InputTextRules.required],
                            formHelpers: controller.formHelpers,
                            name: kEmployeeNumb,
                            controller: controller.formHelpers
                                .getTextController(kEmployeeNumb),
                            label: 'Employee Number',
                            isSmall: true,
                            textInputAction: TextInputAction.next,
                          ),
                          // END: EMPLOYEE NUMB

                          // START: NAME
                          InputText(
                            rules: const [InputTextRules.required],
                            formHelpers: controller.formHelpers,
                            name: kName,
                            controller:
                                controller.formHelpers.getTextController(kName),
                            label: 'Name',
                            textInputAction: TextInputAction.none,
                            isSmall: true,
                          ),
                          // END: NAME

                          // START: INPUT DATE
                          InputDate(
                            name: kDob,
                            rules: const [InputDateRules.required],
                            label: 'Date of Birth',
                            isSmall: true,
                            formHelpers: controller.formHelpers,
                            value: controller.formHelpers.getDateValues(kDob),
                          ),
                          // END: INPUT DATE

                          // START: AGE
                          InputText(
                            formHelpers: controller.formHelpers,
                            name: kAge,
                            controller:
                                controller.formHelpers.getTextController(kAge),
                            label: 'Age',
                            disabled: true,
                            textInputAction: TextInputAction.none,
                            isSmall: true,
                          ),
                          // END: AGE

                          // START: PHONE NUMBER
                          InputText(
                            rules: const [InputTextRules.required],
                            formHelpers: controller.formHelpers,
                            name: kPhoneNumb,
                            controller: controller.formHelpers
                                .getTextController(kPhoneNumb),
                            label: 'Phone Number',
                            textInputAction: TextInputAction.none,
                            isSmall: true,
                          ),
                          // END: PHONE NUMBER

                          // START: EMAIL
                          InputText(
                            rules: const [InputTextRules.required],
                            formHelpers: controller.formHelpers,
                            name: kEmail,
                            controller: controller.formHelpers
                                .getTextController(kEmail),
                            label: 'Email',
                            textInputAction: TextInputAction.none,
                            isSmall: true,
                          ),
                          // END: EMAIL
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
