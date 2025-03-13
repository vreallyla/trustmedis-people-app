import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/text_2_row.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_title.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CertificateTraineDetail extends StatelessWidget {
  const CertificateTraineDetail({super.key});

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
      () => Skeletonizer(
        enabled: c.isLoading.value,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: c.isLoading.value
              ? loadingSkeleton
              : [
                  // TITTLE
                  const MTitle(value: 'Sertifikat'),
                  if (c.vars.value.certificates.isEmpty)
                    const MText(
                      text: '-',
                      level: MTextLevel.md,
                      isBold: true,
                    ),
                  if (c.vars.value.certificates.isNotEmpty)
                    ...c.vars.value.certificates
                        .map((e) => InkWell(
                              onTap: () => {
                                Get.toNamed(RouteKeys().profileEdit,
                                    parameters: {
                                      'id': e.licenseID.toString(),
                                      'type': 'certificate',
                                      'preview': '1',
                                      'titleName':
                                          'Detil Sertifikat dan Pelatihan',
                                    })
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text2Row(
                                        title: 'Nama', value: e.licenseName),
                                  ),
                                  const MSpacingGap(
                                    level: SpacingLevel.l2,
                                    symmetric: MSpacingType.horizontal,
                                  ),
                                  Expanded(
                                    child: Text2Row(
                                        title: 'Nomor', value: e.licenseNumber),
                                  ),
                                ],
                              ),
                            ))
                        .toList(),
                  // TITTLE
                  const MTitle(value: 'Pelatihan'),
                  if (c.vars.value.trainings.isEmpty)
                    const MText(
                      text: '-',
                      level: MTextLevel.md,
                      isBold: true,
                    ),

                  if (c.vars.value.trainings.isNotEmpty)
                    ...c.vars.value.trainings
                        .map((e) => InkWell(
                              onTap: () => {
                                Get.toNamed(RouteKeys().profileEdit,
                                    parameters: {
                                      'id': e.licenseID.toString(),
                                      'type': 'training',
                                      'preview': '1',
                                      'titleName':
                                          'Detil Sertifikat dan Pelatihan',
                                    })
                              },
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text2Row(
                                        title: 'Nama', value: e.licenseName),
                                  ),
                                  const MSpacingGap(
                                    level: SpacingLevel.l2,
                                    symmetric: MSpacingType.horizontal,
                                  ),
                                  Expanded(
                                    child: Text2Row(
                                        title: 'Nomor', value: e.licenseNumber),
                                  ),
                                ],
                              ),
                            ))
                        .toList(),
                ],
        ),
      ),
    );
  }
}
