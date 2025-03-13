import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/paddings/padding_controller.dart';

@Deprecated('changed to MSpacingSide')
class MPaddingSide extends StatelessWidget {
  const MPaddingSide({
    super.key,
    this.level = PaddingLevel.lg,
    this.top = false,
    this.left = false,
    this.bottom = true,
    this.right = false,
    required this.child,
  });

  final PaddingLevel level;
  final bool top;
  final bool left;
  final bool bottom;
  final bool right;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final con = Get.put(PaddingController());
    return Obx(
      () => Padding(
        padding: EdgeInsets.only(
          top: top ? con.getPadding(level) : 0,
          left: left ? con.getPadding(level) : 0,
          bottom: bottom ? con.getPadding(level) : 0,
          right: right ? con.getPadding(level) : 0,
        ),
        child: child,
      ),
    );
  }
}
