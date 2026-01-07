import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/utils/dialog_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_border.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_side.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class ButtonBackOrExc extends StatelessWidget {
  const ButtonBackOrExc({
    super.key,
    this.onExc,
    this.onBack,
    this.disabledBack = false,
    this.disabledExc = false,
    this.labelBack = 'Reject',
    this.labelExc = 'Approve',
    this.hasTopPadding = false,
    this.bgColor = Colors.white,
  });

  final void Function()? onExc;
  final void Function()? onBack;
  final bool disabledBack;
  final bool disabledExc;
  final String labelBack;
  final String labelExc;
  final bool hasTopPadding;
  final Color bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: bgColor,
      child: MSpacingSide(
        topLevel: hasTopPadding ? SpacingLevel.l2 : SpacingLevel.zero,
        child: Row(
          children: [
            Expanded(
              child: ButtonBorder(
                textButton: labelBack,
                isDisabled: disabledBack,
                level: ButtonLevel.md,
                onPressed: onBack != null
                    ? () {
                        FocusScope.of(context).unfocus();
                        return onBack!();
                      }
                    : DialogHelpers().commingSoon,
                width: double.infinity,
                isDanger: true,
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            Expanded(
              child: ButtonPrimary(
                textButton: labelExc,
                isDisabled: disabledExc,
                level: ButtonLevel.md,
                onPressed: onExc != null
                    ? () {
                        FocusScope.of(context).unfocus();

                        return onExc!();
                      }
                    : DialogHelpers().commingSoon,
                width: double.infinity,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
