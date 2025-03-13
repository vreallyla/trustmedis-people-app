import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/text_2_row.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/text_2_row_pdf.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_title.dart';

import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class StrSipDetail extends StatelessWidget {
  const StrSipDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileDetailController>();

    return Obx(
      () => Skeletonizer(
        enabled: c.isLoading.value,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // TITTLE
            const MTitle(value: 'Surat Tanda Registrasi'),

            // NUMB
            Text2Row(
              title: 'Nomor',
              value: c.vars.value.str?.permitNumber ?? '-',
            ),

            // ISSUE DATE
            Text2Row(
              title: 'Tanggal Terbit',
              value: c.vars.value.str?.issuedDate != null
                  ? getCurrentDateWithoutDayWeek(
                      date: c.vars.value.str?.issuedDate)
                  : '-',
            ),

            // EXPIRED DATE
            Text2Row(
              title: 'Berlaku Hingga',
              value: c.vars.value.str?.expiredDate != null
                  ? getCurrentDateWithoutDayWeek(
                      date: c.vars.value.str?.expiredDate)
                  : '-',
            ),

            // PDF
            Text2RowPdf(
              title: 'File Pendukung',
              url: c.vars.value.str?.permitDocumentUrl,
              name: c.vars.value.str?.permitDocumentName,
            ),

            // TITTLE
            const MTitle(value: 'Surat Izin Praktik'),

            // NUMB
            Text2Row(
              title: 'Nomor',
              value: c.vars.value.sip?.permitNumber ?? '-',
            ),

            // ISSUE DATE
            Text2Row(
              title: 'Tanggal Terbit',
              value: c.vars.value.sip?.issuedDate != null
                  ? getCurrentDateWithoutDayWeek(
                      date: c.vars.value.sip?.issuedDate)
                  : '-',
            ),

            // EXPIRED DATE
            Text2Row(
              title: 'Berlaku Hingga',
              value: c.vars.value.sip?.expiredDate != null
                  ? getCurrentDateWithoutDayWeek(
                      date: c.vars.value.sip?.expiredDate)
                  : '-',
            ),

            // PDF
            Text2RowPdf(
              title: 'File Pendukung',
              url: c.vars.value.sip?.permitDocumentUrl,
              name: c.vars.value.sip?.permitDocumentName,
            ),
          ],
        ),
      ),
    );
  }
}
