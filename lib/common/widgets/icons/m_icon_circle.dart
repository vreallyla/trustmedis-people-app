import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';

import 'package:trustmedis_careezy/styles/m_colors.dart';

class MIconCircle extends StatelessWidget {
  const MIconCircle(
      {super.key, this.diameter = 75, this.bg, required this.imgUrl});

  final double diameter;
  final String imgUrl;
  final Color? bg;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      padding: EdgeInsets.all(diameter / 6),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.all(
            Radius.circular(diameter * 2),
          ),
          color: bg ?? MColors.secondary.l6),
      child: SvgPicture.asset(
        imgUrl,
      ),
    );
  }
}
