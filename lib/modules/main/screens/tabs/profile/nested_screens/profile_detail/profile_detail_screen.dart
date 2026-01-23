import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/address_detail.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/biodata_detail.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/certificate_traine_detail.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/education_detail.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/family_detail.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/profile_header.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/profile_tabs.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/widgets/str_sip_detail.dart';

class ProfileDetailScreen extends StatelessWidget {
  const ProfileDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(ProfileDetailController());

    Widget bodyTab(String active) {
      Logger().info('Active Tab run: $active');
      // DATA DIRI
      if (active == ProfileDetailVars().tabs[0].value) {
        return const BiodataDetail();
      }

// CONTACT & ADDRESS
      if (active == ProfileDetailVars().tabs[1].value) {
        return const AddressDetail();
      }

// EDUCATION
      if (active == ProfileDetailVars().tabs[2].value) {
        return const EducationDetail();
      }

      // CERTIFICATE & TRAINING
      if (active == ProfileDetailVars().tabs[3].value) {
        return const CertificateTraineDetail();
      }
      // FAMILY RECORD
      if (active == ProfileDetailVars().tabs[4].value) {
        return const FamilyDetail();
      }

      // STR & SIP
      if (active == ProfileDetailVars().tabs[5].value) {
        return const StrSipDetail();
      }

      return const SizedBox();
    }

    void onRedirectTo() {
      String titleName = 'Edit Profile';

// CONTACT & ADDRESS
      // ignore: unrelated_type_equality_checks
      if (c.tabActive == ProfileDetailVars().tabs[1].value) {
        titleName = 'Edit Kontak & Alamat';
      }

      // EDUCATION
      // ignore: unrelated_type_equality_checks
      if (c.tabActive == ProfileDetailVars().tabs[2].value) {
        titleName = 'Detil Pendidikan';
      }

      // FAMILY RECORD
      // ignore: unrelated_type_equality_checks
      if (c.tabActive == ProfileDetailVars().tabs[3].value) {
        titleName = 'Detil Sertifikat dan Pelatihan';
      }
      // FAMILY RECORD
      // ignore: unrelated_type_equality_checks
      if (c.tabActive == ProfileDetailVars().tabs[4].value) {
        titleName = 'Detil Data Keluarga';
      }

      // STR & SIP
      // ignore: unrelated_type_equality_checks
      if (c.tabActive == ProfileDetailVars().tabs[5].value) {
        titleName = 'Detil STR dan SIP';
      }

      Get.toNamed(RouteKeys().profileEdit, parameters: {
        'tabActive': c.tabActive.value,
        'titleName': titleName,
      });
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: Platform.isAndroid,
        child: RefreshIndicator(
          onRefresh: c.onLoad,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: Get.height,
                  child: Column(
                    children: [
                      const ProfileHeader(),
                      const ProfileTabs(),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Container(
                            width: double.infinity,
                            padding:
                                EdgeInsets.all(spacingList[SpacingLevel.l2]!),
                            child: Obx(() => bodyTab(c.tabActive.value)),
                          ),
                        ),
                      ),
                      Obx(() {
                        if (!c.isLoading.value) {
                          return Container(
                            padding:
                                EdgeInsets.all(spacingList[SpacingLevel.l2]!),
                            width: double.infinity,
                            child: ButtonPrimary(
                              level: ButtonLevel.md,
                              onPressed: onRedirectTo,
                              textButton:
                                  c.isCreate.value ? 'Tambah Data' : 'Ubah',
                            ),
                          );
                        }

                        return const SizedBox();
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
