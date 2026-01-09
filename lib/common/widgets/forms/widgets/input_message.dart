import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/utils/form_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class InputMessage extends StatelessWidget {
  const InputMessage({
    super.key,
    this.helpers,
    required this.childrenKey,
  });

  final FormHelpers? helpers;
  final String childrenKey;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => helpers == null && helpers!.getValidateMessage(childrenKey).isEmpty
          ? const SizedBox(
              height: 0,
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: helpers!
                  .getValidateMessage(childrenKey)
                  .map((e) => MText(
                        text: e,
                        level: MTextLevel.xxs,
                        color: MColors.red.l6,
                      ))
                  .toList(),
            ),
    );
  }
}
