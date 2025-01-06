import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:simfonia_hcis/common/utils/form_helpers.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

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
    return helpers == null
        ? const SizedBox()
        : Obx(
            () => ListView.builder(
              shrinkWrap: true,
              itemCount: helpers!.getValidateMessage(childrenKey).length,
              itemBuilder: (BuildContext context, int index) {
                return MText(
                  text: helpers!.getValidateMessage(childrenKey)[index],
                  level: MTextLevel.xxs,
                  color: MColors.red.l6,
                );
              },
            ),
          );
  }
}
