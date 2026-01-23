import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ButtonText extends StatelessWidget {
  const ButtonText({super.key, required this.text, this.onPressed});

  final String text;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed != null
          ? () {
              FocusScope.of(context).unfocus();

              return onPressed!();
            }
          : ErrorHelpers().toComingSoon,
      child: MText(
        text: text,
        level: MTextLevel.sm,
        isBold: true,
        color: MColors.secondary.l6,
      ),
    );
  }
}
