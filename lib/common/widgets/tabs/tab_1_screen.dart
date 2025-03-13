import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_1_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class Tab1Screen extends StatelessWidget {
  const Tab1Screen({
    super.key,
    required this.data,
    required this.activeVal,
    this.onTap,
  });

  final List<Tab1Model> data;
  final String activeVal;
  final void Function(String value)? onTap;

  @override
  Widget build(BuildContext context) {
    double height = 42;
    double gapContent = 4;

    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: height,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                width: 1,
                color: MColors.grey.l3,
              ),
            ),
          ),
        ),
        SizedBox(
          height: height,
          width: double.infinity,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: tabComponent(gapContent),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> tabComponent(double gapContent) {
    return data
        .map(
          (dt) => InkWell(
            onTap: onTap != null ? () => onTap!(dt.value) : null,
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    width: 1,
                    color: activeVal == dt.value
                        ? Colors.black
                        : Colors.transparent,
                  ),
                ),
              ),
              child: MSpacing(
                level: SpacingLevel.l1,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      dt.iconAsset,
                      width: 16,
                    ),
                    SizedBox(
                      width: gapContent,
                    ),
                    MText(
                      text: dt.label,
                      level: MTextLevel.xs,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ),
          ),
        )
        .toList();
  }
}
