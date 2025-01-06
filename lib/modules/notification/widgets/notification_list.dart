import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/widgets/cards/models/card_no_data_model.dart';
import 'package:simfonia_hcis/common/widgets/fetch_data/fetch_data_list.dart';
import 'package:simfonia_hcis/modules/notification/notification_model.dart';
import 'package:simfonia_hcis/modules/notification/widgets/notification_row.dart';
import 'package:simfonia_hcis/modules/notification/notification_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

class NotificationList extends StatelessWidget {
  const NotificationList({super.key});

  @override
  Widget build(BuildContext context) {
    // final dialogC = Get.find<DialogMessageConttroler>();

    final c = Get.find<NotificationController>();

    List<NotificationModel> dummyData = List.generate(
        6,
        (index) => NotificationModel(
            title: 'dummy',
            subtitle: 'dummy',
            type: NotificationEnum.attendance));

    return Obx(
      () => Skeletonizer(
        enabled: c.loading.value,
        child: SizedBox(
            width: double.infinity,
            child: FetchDataList(
              data: (c.loading.value ? dummyData : c.data)
                  .map((element) => NotificationRow(rowData: element))
                  .toList(),
              onLoad: c.onLoad,
              onRefresh: c.onRefresh,
              noData: CardNoDataModel(
                title: "Tidak Ada Notifikasi",
                imageAsset: Assets.infoNoDataLeave,
                subtitle: 'Data Notifikasi Tidak ditemukan',
                btnText: 'Muat Ulang',
                withBtn: true,
                btnWidth: 216,
                onClickBtn: c.getList,
              ),
            )),
      ),
    );
  }
}
