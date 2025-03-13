import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/text_2_row.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/profile/nested_screens/profile_detail/profile_detail_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BiodataDetail extends StatelessWidget {
  const BiodataDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.find<ProfileDetailController>();
    return Obx(
      () => Skeletonizer(
        enabled: c.isLoading.value,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text2Row(
            title: 'No Pegawai',
            value: c.vars.value.biodata.employeeNumb,
          ),
          Text2Row(
            title: 'Nama Pegawai',
            value: c.vars.value.biodata.employeeName,
          ),
          Text2Row(
            title: 'Tempat Lahir',
            value: c.vars.value.biodata.placeOfBirth,
          ),
          Text2Row(
            title: 'Tanggal Lahir',
            value: c.vars.value.biodata.dob != null
                ? getCurrentDateWithoutDayWeek(
                    date: DateTime.parse(c.vars.value.biodata.dob!),
                  )
                : '-',
          ),
          Text2Row(
            title: 'Umur',
            value: c.vars.value.biodata.age,
          ),
          Text2Row(
            title: 'Bahasa',
            value: c.vars.value.biodata.laguage,
          ),
          Text2Row(
            title: 'Agama',
            value: c.vars.value.biodata.religion,
          ),
          Text2Row(
            title: 'Kewarganegaraan',
            value: c.vars.value.biodata.nationlity,
          ),
          Text2Row(
            title: 'Suku',
            value: c.vars.value.biodata.race,
          ),
          Text2Row(
            title: 'Lokasi Unit Kerja',
            value: c.vars.value.biodata.branch,
          ),
          Text2Row(
            title: 'Jenis Kelamin',
            value: c.vars.value.biodata.gender,
          ),
        ]),
      ),
    );
  }
}
