import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class InputDesc extends StatelessWidget {
  const InputDesc({
    super.key,
    this.text,
  });

  final String? text;

  @override
  Widget build(BuildContext context) {
    return text != null
        ? MText(
            text: text!,
            level: MTextLevel.xxs,
            color: MColors.grey.l6,
          )
        : const SizedBox();
  }
}
