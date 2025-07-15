import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/scafold_main.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/m_spacing.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/modules/main/main_controller.dart';

class RequestNestedScafold extends StatelessWidget {
  const RequestNestedScafold({
    super.key,
    required this.child,
    required this.title,
    this.withoutPadding = false,
    this.withoutScroll = false,
    this.actions,
    this.header,
  });

  final bool withoutPadding;
  final bool withoutScroll;
  final String title;
  final Widget child;
  final Widget? header;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final mainC = Get.find<MainController>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, _) {
        mainC.removeNextRouteOnLast();
      },
      child: ScafoldMain(
        actions: actions,
        title: title,
        backEvent: mainC.removeNextRouteOnLast,
        header: header,
        child: withoutScroll
            ? content()
            : SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: content(),
              ),
      ),
    );
  }

  Widget content() {
    return withoutPadding
        ? child
        : MSpacing(
            level: SpacingLevel.l2,
            child: child,
          );
  }
}
