import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:skeletonizer/skeletonizer.dart';

class BadgeLarge extends StatelessWidget {
  const BadgeLarge({
    super.key,
    required this.text,
    required this.imgUrl,
    this.textColor,
    this.bgColor,
  });

  final String text;
  final String imgUrl;
  final Color? textColor;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
        height: 30,
        width: double.infinity,
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.all(
              Radius.circular(4),
            ),
          ),
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(imgUrl),
              const SizedBox(
                width: 6,
              ),
              MText(
                level: MTextLevel.xs,
                text: text,
                color: textColor,
              ),
            ],
          ),
        ));
  }
}
