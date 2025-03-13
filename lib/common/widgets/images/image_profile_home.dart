import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/widgets/images/image_rounded_corner.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';

class ImageProfileHome extends StatelessWidget {
  const ImageProfileHome({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = Get.find<AuthCredentialController>();

    return Row(
      children: [
        // START IMAGE ---------------------------------------------
        ImageRoundedCorner(
          imgUrl: authC.vars.value.photo,
        ),
        // END IMAGE -----------------------------------------------

        // START GAP ---------------------------------------------
        const MSpacingGap(
          symmetric: MSpacingType.horizontal,
          level: SpacingLevel.l2,
        ),
        // END GAP -----------------------------------------------

        // START INFO DETAIL ---------------------------------------------
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MText(
                color: Colors.white,
                text: 'Selamat datang,',
                level: MTextLevel.sm,
              ),
              SizedBox(
                child: MText(
                  color: Colors.white,
                  isElipsis: true,
                  text: (authC.vars.value.employeeName ?? 'Annon'),
                  level: MTextLevel.lg,
                  isBold: true,
                ),
              )
            ],
          ),
        ),
        // END INFO DETAIL -----------------------------------------------
      ],
    );
  }
}
