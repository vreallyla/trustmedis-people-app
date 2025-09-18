import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ComboBoxOpt extends StatelessWidget {
  const ComboBoxOpt({
    super.key,
    required this.text,
    this.isActive = false,
    this.useCheckIcon = false,
    this.onPressed,
  });

  final String text;
  final bool isActive;
  final bool useCheckIcon;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: EdgeInsets.zero,
      ),
      onPressed: onPressed,
      child: MSpacingSide(
        topLevel: SpacingLevel.l2,
        child: Container(
          padding: const EdgeInsets.only(bottom: 4),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1.5,
                color: MColors.grey.l3,
              ),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: isActive
                    ? MText(
                        text: text,
                        level: MTextLevel.md,
                        color: MColors.secondary.l6,
                        isElipsis: true,
                      )
                    : MText(
                        text: text,
                        level: MTextLevel.md,
                        color: MColors.dark.l6,
                        isElipsis: true,
                      ),
              ),
              const MSpacingGap(
                level: SpacingLevel.l1,
                symmetric: MSpacingType.horizontal,
              ),
              indicatorIcon()
            ],
          ),
        ),
      ),
    );
  }

  Container indicatorIcon() {
    return Container(
      alignment: Alignment.center,
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        border: Border.all(
          width: 2,
          color: isActive ? MColors.secondary.l6 : MColors.grey.l4,
        ),
        borderRadius: BorderRadius.all(
          Radius.circular(useCheckIcon ? 4 : 32),
        ),
      ),
      child: isActive
          ? Container(
              width: useCheckIcon ? 14 : 12,
              height: useCheckIcon ? 14 : 12,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.all(
                  Radius.circular(useCheckIcon ? 2 : 32),
                ),
                color: MColors.secondary.l6,
              ),
            )
          : const SizedBox(),
    );
  }
}
