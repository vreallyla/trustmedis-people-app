import 'dart:math';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
// import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';
import 'package:trustmedis_careezy/common/widgets/fetch_data/fetch_data_list.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:pull_to_refresh_plus/pull_to_refresh_plus.dart';

class NotificationList extends StatefulWidget {
  const NotificationList({super.key});

  @override
  State<NotificationList> createState() => _NotificationListState();
}

class _NotificationListState extends State<NotificationList> {
  List<Widget> data = [
    MSpacingSide(
      bottomLevel: SpacingLevel.l2,
      child: ButtonCard(
        onPressed: DialogHelpers().commingSoon,
        removePaddingBottom: true,
        title: 'Townhall Februari',
        subtitle: '22 December 2022',
        imageUrl: 'https://ui-avatars.com/api/?name=Sr%20na',
      ),
    ),
    MSpacingSide(
      bottomLevel: SpacingLevel.l2,
      child: ButtonCard(
        onPressed: DialogHelpers().commingSoon,
        removePaddingBottom: true,
        title: 'Permission Approved',
        subtitle: '22 December 2022',
        imageUrl: 'https://ui-avatars.com/api/?name=John%20na',
      ),
    ),
    MSpacingSide(
      bottomLevel: SpacingLevel.l2,
      child: ButtonCard(
        onPressed: DialogHelpers().commingSoon,
        removePaddingBottom: true,
        title: 'Leave Rejected',
        subtitle: '22 December 2022',
        imageUrl: 'https://ui-avatars.com/api/?name=Ar%20ba',
      ),
    ),
    MSpacingSide(
        bottomLevel: SpacingLevel.l2,
        child: ButtonCard(
          onPressed: DialogHelpers().commingSoon,
          removePaddingBottom: true,
          title: 'Welcome to the Apps',
          subtitle: '22 December 2022',
          imageType: ButtonCardType.assetSvg,
          imageUrl: Assets.iconPin,
          imageBg: MColors.secondary.l1,
        )),
  ];

  void onRefresh(
    RefreshController refreshController,
  ) async {
    await Future.delayed(const Duration(seconds: 2));
    data = data.whereIndexed((index, _) => index < 4).toList();
    setState(() {});

    refreshController.refreshCompleted();
  }

  void onLoad(RefreshController refreshController, int page) async {
    await Future.delayed(const Duration(seconds: 2));
    data.add(data[Random().nextInt(data.length - 1)]);
    data.add(data[Random().nextInt(data.length - 1)]);
    data.add(data[Random().nextInt(data.length - 1)]);
    data.add(data[Random().nextInt(data.length - 1)]);
    data.add(data[Random().nextInt(data.length - 1)]);
    data.add(data[Random().nextInt(data.length - 1)]);

    setState(() {});
    refreshController.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    // final dialogC = Get.find<DialogMessageConttroler>();

    return SizedBox(
        width: double.infinity,
        height: Get.height - 218,
        child: FetchDataList(
          data: data,
          onLoad: onLoad,
          onRefresh: onRefresh,
        ));
  }
}
