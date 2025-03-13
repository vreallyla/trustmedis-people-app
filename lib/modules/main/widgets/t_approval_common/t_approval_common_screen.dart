import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';

import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';

import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/t_approval_common_model.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/widgets/t_approval_common_card.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/widgets/t_approval_common_comment_bottom_sheet.dart';
import 'package:trustmedis_careezy/modules/main/widgets/t_approval_common/widgets/t_approval_common_delimiter.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:skeletonizer/skeletonizer.dart';

class TApprovalCommon extends StatelessWidget {
  const TApprovalCommon({
    super.key,
    this.approvals = const [],
    this.mockCardTotal = 3,
    this.loading = false,
  });

  final List<TApprovalCommongModel> approvals;
  final int mockCardTotal;
  final bool loading;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: MColors.grey.l0,
      ),
      child: MSpacing(
        symmetric: MSpacingType.vertical,
        level: SpacingLevel.l2,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: cardCol(),
          ),
        ),
      ),
    );
  }

  List<Widget> cardCol() {
    final loadingMock = List.filled(mockCardTotal, 0)
        .map((e) => TApprovalCommongModel(
            name: 'okokoko',
            photoUrl: 'das',
            role: 'staf',
            status: 'PENDING',
            comment: 'okokok'))
        .toList();

    if (!loading && approvals.isEmpty) {
      return [
        Container(
          alignment: Alignment.center,
          child: const MText(
            text: 'Approver not found',
          ),
        )
      ];
    }

    void openComment(String comment) {
      if (loading) return;

      Get.bottomSheet(
          TApprocalCommonBottomSheet(
            comment: comment,
          ),
          isScrollControlled: true);
    }

    return (loading ? loadingMock : approvals)
        .mapIndexed((i, e) => Row(
              children: [
                if (i > 0) const TApprocalCommonDelimiter(),
                InkWell(
                  onTap: () => openComment(e.comment ?? 'No comment'),
                  child: Skeletonizer(
                    enabled: loading,
                    child: TApprocalCommonCard(approval: e),
                  ),
                ),
              ],
            ))
        .toList();
  }
}
