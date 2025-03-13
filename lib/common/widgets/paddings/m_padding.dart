import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/paddings/padding_controller.dart';

@Deprecated('changed to MSpacing')
class MPadding extends StatelessWidget {
  const MPadding({
    super.key,
    this.level = PaddingLevel.lg,
    this.horizontal = true,
    this.vertical = false,
    required this.child,
  });

  final PaddingLevel level;
  final bool horizontal;
  final bool vertical;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final con = Get.put(PaddingController());
    return Obx(
      () => Padding(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal ? con.getPadding(level) : 0,
          vertical: vertical ? con.getPadding(level) : 0,
        ),
        child: child,
      ),
    );
  }
}
