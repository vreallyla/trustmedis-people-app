import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing_gap.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:iconify_design/iconify_design.dart';

class TabWithIconify extends StatelessWidget {
  const TabWithIconify({
    super.key,
    required this.data,
    required this.activeVal,
    this.onTap,
  });

  final List<TabWithIconifyModel> data;
  final String activeVal;
  final void Function(String value)? onTap;

  @override
  Widget build(BuildContext context) {
    double height = 54;

    return Container(
      width: double.infinity,
      height: height,
      color: Colors.white,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: tabOpts(),
        ),
      ),
    );
  }

  List<InkWell> tabOpts() {
    return data
        .map((e) => InkWell(
              onTap: onTap != null ? () => onTap!(e.value) : null,
              child: Container(
                padding: EdgeInsets.all(spacingList[SpacingLevel.l1_5]!),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: activeVal == e.value
                        ? BorderSide(
                            width: 1,
                            color: MColors.blueIHC.l6,
                          )
                        : BorderSide.none,
                  ),
                ),
                child: Row(
                  children: [
                    IconifyIcon(
                      icon: e.iconifyKey,
                      color: Colors.black,
                      size: 12,
                    ),
                    const MSpacingGap(
                      level: SpacingLevel.l1,
                      symmetric: MSpacingType.horizontal,
                    ),
                    MText(
                      text: e.label,
                      level: MTextLevel.xs,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ))
        .toList();
  }
}
