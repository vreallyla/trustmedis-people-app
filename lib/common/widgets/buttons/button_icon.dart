import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/utils/error_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';

class ButtonIcon extends StatelessWidget {
  const ButtonIcon({
    super.key,
    this.width,
    this.height,
    this.onPressed,
    this.bg,
    this.borderColor,
    required this.imgUrl,
    this.isSvg = true,
    this.hasBorder = true,
    this.isRound = false,
    this.iconWidth = 20,
    this.iconHeight = 20,
  });

  final String imgUrl;
  final bool isSvg;
  final Color? bg;
  final Color? borderColor;
  final bool hasBorder;
  final bool isRound;
  final double? width;
  final double? height;
  final double? iconWidth;
  final double? iconHeight;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    // ignore: non_constant_identifier_names
    IconButton Button = IconButton(
      padding: const EdgeInsets.all(9),
      icon: SvgPicture.asset(
        imgUrl,
        height: iconHeight,
        width: iconWidth,
      ),
      iconSize: 60,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(bg ?? Colors.transparent),
        padding: WidgetStateProperty.all<EdgeInsets>(
            EdgeInsets.all(spacingList[SpacingLevel.l1]!)),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(isRound ? 50 : 4.0),
            side: BorderSide(
                width: 1.5,
                color: borderColor ??
                    (!hasBorder ? Colors.transparent : Colors.white)),
          ),
        ),
      ),
      onPressed: onPressed != null
          ? () {
              FocusScope.of(context).unfocus();

              return onPressed!();
            }
          : ErrorHelpers().toComingSoon,
    );

    return width == null && height == null
        ? SizedBox(
            child: Button,
          )
        : width != null && height != null
            ? SizedBox(
                width: width,
                height: height,
                child: Button,
              )
            : width != null
                ? SizedBox(
                    width: width,
                    child: Button,
                  )
                : SizedBox(
                    height: height,
                    child: Button,
                  );
  }
}
