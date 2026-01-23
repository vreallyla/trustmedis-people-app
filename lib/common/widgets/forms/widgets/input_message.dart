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
    if (helpers == null) {
      return const SizedBox(height: 0);
    }

    return Obx(
      () {
        // Access the observable to register the dependency
        final _ = helpers!.validateC.validates;
        final messages = helpers!.getValidateMessage(childrenKey);
        
        return messages.isEmpty
            ? const SizedBox(height: 0)
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: messages
                    .map((e) => MText(
                          text: e,
                          level: MTextLevel.xxs,
                          color: MColors.red.l6,
                        ))
                    .toList(),
              );
      },
    );
  }
}
