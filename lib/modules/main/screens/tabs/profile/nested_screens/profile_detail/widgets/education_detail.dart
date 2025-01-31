import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/tabs/text_2_row.dart';
import 'package:simfonia_hcis/common/widgets/tabs/text_2_row_pdf.dart';

import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class EducationDetail extends StatelessWidget {
  const EducationDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileDetailController>();

    return Obx(
      () => Skeletonizer(
        enabled: c.isLoading.value,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // LEVEL
            Text2Row(
              title: 'Jenjang',
              value: c.vars.value.education?.educationLevel ?? '-',
            ),

            // INSTITUTION
            Text2Row(
              title: 'Instuitusi Pendidikan',
              value: c.vars.value.education?.universityName ?? '-',
            ),

        
            Text2Row(
              title: 'Jurusan',
              value: c.vars.value.education?.major ?? '-',
            ),

            // MAJOR
            Text2Row(
              title: 'Tahun Lulus',
              value: c.vars.value.education?.graduationYear ?? '-',
            ),

            // File
            Text2RowPdf(
              title: 'File Pendukung',
              url: c.vars.value.education?.fileUrl,
              name: c.vars.value.education?.fileName,
            ),

         
          ],
        ),
      ),
    );
  }
}
