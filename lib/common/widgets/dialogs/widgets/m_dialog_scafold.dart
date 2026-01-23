import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/widgets/dialogs/m_dialog_vars.dart';

class MDialogScafold extends StatelessWidget {
  const MDialogScafold({
    super.key,
    this.onBack,
    required this.child,
  });

  final void Function()? onBack;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final vars = MDialogVars();

    // todo: fix issues: back navigator event running 2x
    // temp fix -> remove back event on PopScope
    // next issues: cannot back when click black transparent
    void excBack() async {
      await Future.delayed(const Duration(milliseconds: 250));
      return;
    }

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, _) {
        excBack();
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          bottom: Platform.isAndroid,
          child: Stack(
            children: [
              GestureDetector(
                onTap: onBack ?? Get.back,
                child: Container(
                  width: vars.width,
                  height: vars.height,
                  decoration: BoxDecoration(
                    color: Colors.grey.withAlpha((0.1 * 255).toInt()),
                  ),
                ),
              ),
              child,
            ],
          ),
        ),
      ),
    );
  }
}
