import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/common/widgets/tabs/text_2_row.dart';
import 'package:simfonia_hcis/common/widgets/tabs/text_2_row_array.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_title.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:simfonia_hcis/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class AddressDetail extends StatelessWidget {
  const AddressDetail({super.key});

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
            const MTitle(value: 'Alamat'),

            // COUNTRY
            Text2Row(
              title: 'Negara',
              value: c.vars.value.address.countryName,
            ),

            // PROVINCE
            Text2Row(
              title: 'Provinsi',
              value: c.vars.value.address.provinceName,
            ),

            // CITY
            Text2Row(
              title: 'Kota',
              value: c.vars.value.address.cityName,
            ),

            // DISTRICT
            Text2Row(
              title: 'Kecamatan',
              value: c.vars.value.address.districtName,
            ),

            // STREET
            Text2Row(
              title: 'Jalan',
              value: c.vars.value.address.streetAddress,
            ),

            // SUBDISTRICT
            Text2Row(
              title: 'Kelurahan',
              value: c.vars.value.address.subdistrictName,
            ),

            // RT
            Text2Row(
              title: 'RT',
              value: c.vars.value.address.rt,
            ),

            // RW
            Text2Row(
              title: 'RW',
              value: c.vars.value.address.rw,
            ),

            // POSTCODE
            Text2Row(
              title: 'Kode Pos',
              value: c.vars.value.address.postcode,
            ),

            // TITTLE
            const MTitle(value: 'Kontak'),

            c.vars.value.address.phoneProvider.isEmpty ||
                    c.vars.value.address.email.isEmpty
                ? const MText(
                    text: '-',
                    level: MTextLevel.md,
                    isBold: true,
                  )
                : Column(
                    children: [
                      if (c.vars.value.address.phoneProvider.isNotEmpty)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text2RowArray(
                              title: 'Provider',
                              values: c.vars.value.address.phoneProvider
                                  .map<String?>((e) => e.provider)
                                  .toList(),
                            ),
                            const MSpacingGap(
                              level: SpacingLevel.l6,
                              symmetric: MSpacingType.horizontal,
                            ),
                            Expanded(
                              child: Text2RowArray(
                                title: 'No. Telepon',
                                values: c.vars.value.address.phoneProvider
                                    .map<String?>((e) => e.provider)
                                    .toList(),
                              ),
                            )
                          ],
                        ),
                      if (c.vars.value.address.email.isNotEmpty)
                        Text2RowArray(
                          title: 'Email',
                          values: c.vars.value.address.email
                              .map<String?>((e) => e)
                              .toList(),
                        ),
                    ],
                  ),

            // TITTLE
          ],
        ),
      ),
    );
  }
}
