import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/profile_edit_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/widget/address_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/widget/biodata_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/widget/certificate_traine_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/widget/education_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/widget/family_form.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_edit/widget/str_sip_form.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileEditScreen extends StatelessWidget {
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ProfileEditController());
    final queryParams = Get.parameters; // Mendapatkan query params sebagai Map

    Widget onWidgetActive() {
      if (c.detailC.tabActive.value == ProfileDetailVars().tabs[0].value) {
        return const BiodataForm();
      }

      if (c.detailC.tabActive.value == ProfileDetailVars().tabs[1].value) {
        return const AddressForm();
      }

      if (c.detailC.tabActive.value == ProfileDetailVars().tabs[2].value) {
        return const EducationDetail();
      }

      if (c.detailC.tabActive.value == ProfileDetailVars().tabs[3].value) {
        return const CertificateTraineForm();
      }
      if (c.detailC.tabActive.value == ProfileDetailVars().tabs[4].value) {
        return const FamilyForm();
      }
      if (c.detailC.tabActive.value == ProfileDetailVars().tabs[5].value) {
        return const StrSipForm();
      }

      return const SizedBox();
    }

    return ScafoldMain(
      title: queryParams['titleName'] ?? 'Edit Data',
      backEvent: () {
        c.detailC.onLoad();
        Get.back();
      },
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.all(spacingList[SpacingLevel.l2]!),
                child: Obx(
                  () => Skeletonizer(
                      enabled: c.detailC.isLoading.value,
                      child: onWidgetActive()),
                ),
              ),
            ),
          ),
          Obx(
            () => c.detailC.isLoading.value
                ? const SizedBox()
                : Container(
                    padding: EdgeInsets.all(spacingList[SpacingLevel.l2]!),
                    width: double.infinity,
                    child: ButtonPrimary(
                      level: ButtonLevel.md,
                      onPressed: () => queryParams['preview'] != null
                          ? Get.toNamed(RouteKeys().profileEdit, parameters: {
                              'id': queryParams['id']!,
                              ...(queryParams['type'] != null
                                  ? {'type': queryParams['type']!}
                                  : {}),
                              'titleName': queryParams['titleName']!,
                            })
                          : c.onSubmit(),
                      isLoading: c.isLoading.value,
                      textButton:
                          queryParams['preview'] != null ? 'Ubah' : 'Simpan',
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
