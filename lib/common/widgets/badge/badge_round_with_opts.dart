import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/cards/models/card_trans_row_model.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:iconify_design/iconify_design.dart';

class BadgeRoundWithOpts extends StatelessWidget {
  const BadgeRoundWithOpts({super.key, this.statusOpts, this.statusValue});

  final List<CardTransRowStatus>? statusOpts;
  final String? statusValue;

  @override
  Widget build(BuildContext context) {
    CardTransRowStatus? status = statusValue == null || statusOpts!.isEmpty
        ? null
        : statusOpts!.firstWhere((e) => e.value == statusValue);

    if (status == null) return const SizedBox();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: spacingList[SpacingLevel.l1_5]!,
        vertical: spacingList[SpacingLevel.l0_5]!,
      ),
      decoration: BoxDecoration(
        color: status.bgColor,
        borderRadius: BorderRadius.all(
          Radius.circular(
            spacingList[SpacingLevel.l2]!,
          ),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconifyIcon(
            icon: status.iconify,
            color: status.textColor ?? Colors.white,
            size: 12,
          ),

          // GAP
          const MSpacingGap(
            level: SpacingLevel.l0,
            symmetric: MSpacingType.horizontal,
          ),

          MText(
            text: status.label,
            level: MTextLevel.xxs,
            color: status.textColor ?? Colors.white,
            isBold: true,
          ),
        ],
      ),
    );
  }
}
