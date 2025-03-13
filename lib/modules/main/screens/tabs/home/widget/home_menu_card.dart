import 'package:collection/collection.dart';
import 'package:flutter/cupertino.dart';
import 'package:trustmedis_careezy/common/widgets/cards/card_plain.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/home_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/home/widget/home_menu_icon.dart';

class HomeMenuCard extends StatelessWidget {
  const HomeMenuCard({super.key});

  @override
  Widget build(BuildContext context) {
    const SpacingLevel paddingLevel = SpacingLevel.l3;

    return CardPlain(
        paddingLevel: paddingLevel,
        child: Column(
          children: [
            Row(
              children: homeMenuOpts
                  .slice(0, 3)
                  .map(
                    (dt) => (HomeMenuIcon(
                      data: dt,
                    )),
                  )
                  .toList(),
            ),

            // GAP
            const MSpacingGap(
              level: paddingLevel,
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: homeMenuOpts
                  .slice(3)
                  .map(
                    (dt) => (HomeMenuIcon(
                      data: dt,
                    )),
                  )
                  .toList(),
            ),
          ],
        ));
  }
}
