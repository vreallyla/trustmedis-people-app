import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ScafoldMain extends StatelessWidget {
  const ScafoldMain({
    super.key,
    required this.title,
    required this.child,
    this.header,
    this.actions,
    this.backEvent,
  });

  final String title;
  final Widget child;
  final Widget? header;
  final List<Widget>? actions;
  final void Function()? backEvent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        surfaceTintColor: MColors.primary.l6,
        backgroundColor: Colors.white,
        actions: actions,
        leading: backEvent == null
            ? const SizedBox()
            : TextButton(
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: const Size(0, 0),
                ),
                onPressed: backEvent!,
                child: SvgPicture.asset(
                  Assets.iconBackBlack,
                  width: 16,
                  height: 16,
                ),
              ),
        elevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          // Status bar color
          statusBarColor: MColors.grey.l2,
          statusBarIconBrightness: Brightness.dark, // For Android (dark icons)
          statusBarBrightness: Brightness.light, // For iOS (dark icons)
        ),
        title: MText(
          text: title,
          level: MTextLevel.lg,
          isBold: true,
        ),
      ),
      body: SafeArea(
        bottom: Platform.isAndroid,
        child: Column(
          children: [
            header ?? const SizedBox(),
            Expanded(
              child: child,
            )
          ],
        ),
      ),
    );
  }
}
