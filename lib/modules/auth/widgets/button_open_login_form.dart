import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class ButtonOpenLoginForm extends StatelessWidget {
  const ButtonOpenLoginForm({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MSpacing(
      symmetric: MSpacingType.horizontal,
      level: SpacingLevel.l2,
      child: Container(
        color: Colors.white,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // GAP SPACE
              const MSpacingGap(
                level: SpacingLevel.l5,
              ),

              // LOGIN BUTTON
              ButtonPrimary(
                onPressed: () => Get.toNamed(RouteKeys().authLogin),
                textButton: 'Mulai',
                withIcon: true,

                width: double.infinity,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
