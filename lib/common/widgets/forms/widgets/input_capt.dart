import 'package:flutter/material.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

class InputCapt extends StatelessWidget {
  const InputCapt({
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
