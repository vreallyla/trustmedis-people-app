import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/text_2_row.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class FamilyDetail extends StatelessWidget {
  const FamilyDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileDetailController>();

    List<Row> loadingSkeleton = List.generate(
      4,
      (_) => const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text2Row(title: 'Status Anggota', value: ''),
          ),
          MSpacingGap(
            level: SpacingLevel.l2,
            symmetric: MSpacingType.horizontal,
          ),
          Expanded(
            child: Text2Row(title: 'Nama', value: ''),
          ),
        ],
      ),
    );

    return Obx(
      () => !c.isLoading.value && c.vars.value.families.isEmpty
          ? const MSpacingSide(
              topLevel: SpacingLevel.l12,
              child: Center(
                child: MText(text: 'Data keluarga masih kosong'),
              ),
            )
          : Skeletonizer(
              enabled: c.isLoading.value,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: c.isLoading.value
                    ? loadingSkeleton
                    : c.vars.value.families
                        .map((e) => InkWell(
                              onTap: () => {
                                Get.toNamed(RouteKeys().profileEdit,
                                    parameters: {
                                      'id': e.employeeFamilyID.toString(),
                                      'titleName': 'Detail Data Keluarga',
                                    })
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text2Row(
                                        title: 'Status Anggota',
                                        value: e.memberStatus),
                                  ),
                                  const MSpacingGap(
                                    level: SpacingLevel.l2,
                                    symmetric: MSpacingType.horizontal,
                                  ),
                                  Expanded(
                                    child: Text2Row(
                                        title: 'Nama', value: e.familyName),
                                  ),
                                ],
                              ),
                            ))
                        .toList(),
              ),
            ),
    );
  }
}
