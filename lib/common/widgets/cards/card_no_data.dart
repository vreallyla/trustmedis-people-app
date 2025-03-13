import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';

class CardNoData extends StatelessWidget {
  const CardNoData({super.key, this.message = 'Data masih kosong'});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: 168,
        child: Column(
          children: [
            Image.asset(Assets.noData),
            MText(
              text: message,
              color: typographyLightMoreColor,
              level: MTextLevel.sm,
            ),
          ],
        ),
      ),
    );
  }
}
