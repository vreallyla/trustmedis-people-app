import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:simfonia_hcis/common/constants/assets.dart';
import 'package:simfonia_hcis/common/utils/dialog_helpers.dart';
import 'package:simfonia_hcis/common/widgets/spacing/m_spacing_gap.dart';
import 'package:simfonia_hcis/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:simfonia_hcis/common/widgets/typography/m_text.dart';
import 'package:simfonia_hcis/common/widgets/typography/models/m_text_model.dart';
import 'package:simfonia_hcis/styles/m_colors.dart';

class AuthFooter extends StatelessWidget {
  const AuthFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 28,
      color: MColors.grey.l0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(Assets.iconIntruction),
          const MSpacingGap(
            symmetric: MSpacingType.horizontal,
            level: SpacingLevel.l0,
          ),
          MText(
            text: 'Dengan masuk, anda setuju dengan',
            color: MColors.grey.l6,
            level: MTextLevel.xs,
          ),
          const MSpacingGap(
            symmetric: MSpacingType.horizontal,
            level: SpacingLevel.l0,
          ),
          TextButton(
            onPressed: DialogHelpers().commingSoon,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
            ),
            child: MText(
              text: 'Terms & Condition',
              color: MColors.grey.l6,
              level: MTextLevel.xs,
              useUnderscore: true,
            ),
          )
        ],
      ),
    );
  }
}
