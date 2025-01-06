import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

class ComboBoxHeader extends StatelessWidget {
  const ComboBoxHeader({
    super.key,
    this.goBack,
    required this.label,
  });

  final void Function()? goBack;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            width: 1,
            color: MColors.grey.l4,
          ),
        ),
      ),
      child: MSpacing(
        symmetric: MSpacingType.vertical,
        level: SpacingLevel.l0,
        child: Stack(
          alignment: Alignment.centerRight,
          children: [
            // START: TITLE
            Center(
              child: MText(
                text: 'Pilih $label',
                level: MTextLevel.lg,
                isBold: true,
              ),
            ),
            // END: TITLE

            // START: CLOSE ICON
            IconButton(
              padding: EdgeInsets.zero,
              onPressed: goBack,
              icon: SvgPicture.asset(
                Assets.iconTimes,
                width: 24,
              ),
            ),
            // END: CLOSE ICON
          ],
        ),
      ),
    );
  }
}
