import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class InputLabel extends StatelessWidget {
  const InputLabel({
    super.key,
    this.isRequired = false,
    this.hideLabel = false,
    required this.label,
  });

  final bool isRequired;
  final bool hideLabel;
  final String label;

  @override
  Widget build(BuildContext context) {
    Widget requiredWidget() {
      return isRequired
          ? MText(
              text: '*',
              level: MTextLevel.sm,
              color: MColors.red.l6,
            )
          : const SizedBox();
    }

    return !hideLabel
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 3),
                child: MText(
                  text: label,
                  level: MTextLevel.xs,
                  color: MColors.dark.l6,
                  isBold: true,
                ),
              ),
              requiredWidget(),
            ],
          )
        : const SizedBox();
  }
}
