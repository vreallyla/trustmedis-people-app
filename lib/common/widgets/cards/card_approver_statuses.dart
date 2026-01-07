import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/bottom_sheets/bottom_sheet_comment_approver.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_approver_model.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class CardApproverStatuses extends StatelessWidget {
  const CardApproverStatuses(
      {super.key, required this.approvers, this.isLoading = false});

  final List<CardApproverModel> approvers;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(spacingList[SpacingLevel.l2]!),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
            children: (isLoading || approvers.isEmpty
                    ? List.generate(
                        2,
                        (index) => CardApproverModel(
                          name: 'Loading...',
                          position: 'Loading',
                          status: CardApproverStatus.pending,
                        ),
                      )
                    : approvers)
                .mapIndexed(
                  (i, dt) => Row(
                    children: [
                      approverDetail(dt),
                      if (isLoading && approvers.isEmpty
                          ? i < 2
                          : i < approvers.length - 1)
                        delimiter(),
                    ],
                  ),
                )
                .toList()),
      ),
    );
  }

  Widget delimiter() {
    return Container(
      margin: EdgeInsets.all(spacingList[SpacingLevel.l1_5]!),
      height: 2,
      width: 24,
      decoration: BoxDecoration(
        color: MColors.grey.l3,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  InkWell approverDetail(CardApproverModel data) {
    final isApproved = data.status == CardApproverStatus.approved;
    final isPending = data.status == CardApproverStatus.pending;
    return InkWell(
      onTap: () {
        if (isPending) return;

        Get.bottomSheet(
          BottomSheetCommentApprover(
            status: isApproved ? 'Disetujui' : 'Ditolak',
            comment: data.description,
          ),
          isScrollControlled: true,
        );
      },
      child: Row(
        children: [
          //  START: PHOTO APPROVER
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(64),
              border: isPending
                  ? null
                  : Border.all(
                      color: isApproved ? MColors.greenIHC.l6 : MColors.red.l6,
                      width: 2,
                    ),
            ),
            child: data.imageUrl == null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(64),
                    child: Image.asset(
                      Assets.userPlaceHolder,
                      height: 32,
                      width: 32,
                      fit: BoxFit.cover,
                    ),
                  )
                : ImageNetwork(
                    imageUrl: data.imageUrl!,
                    isRounded: true,
                    height: 32,
                    width: 32,
                  ),
          ),
          //  END: PHOTO APPROVER

          // GAP
          MSpacingGap(
            symmetric: MSpacingType.horizontal,
            level: SpacingLevel.l1,
          ),

          // START: APPROVER NAME
          Container(
            constraints: BoxConstraints(
              maxWidth: 92,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                MText(
                  text: data.name,
                  level: MTextLevel.xs,
                  isBold: true,
                  maxLines: 1,
                  isElipsis: true,
                ),

                // GAP
                MSpacingGap(
                  level: SpacingLevel.l0,
                ),
                MText(
                  text: data.position,
                  level: MTextLevel.xxs,
                  maxLines: 1,
                  isElipsis: true,
                ),
              ],
            ),
          )
          // END: APPROVER NAME
        ],
      ),
    );
  }
}
