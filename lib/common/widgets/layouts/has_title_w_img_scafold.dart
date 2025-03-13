import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_icon.dart';
import 'package:trustmedis_careezy/common/widgets/images/image_square.dart';

class HasTitleWImgScafold extends StatelessWidget {
  const HasTitleWImgScafold({
    super.key,
    required this.child,
    this.canBack = true,
    required this.title,
    this.contentImg,
    required this.contentDesc,
  });

  final Widget child;
  final bool canBack;
  final String title;
  final String? contentImg;
  final String contentDesc;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: ButtonIcon(
          imgUrl: Assets.iconBack,
          onPressed: () => Navigator.of(context).pop(),
          hasBorder: false,
        ),
        backgroundColor: defaultColors['appbarBg'],
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: SafeArea(
          child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            children: [
              const ImageSquare(),
              const SizedBox(
                height: 16,
              ),
              Text(contentDesc),
              const SizedBox(
                height: 32,
              ),
              child
            ],
          ),
        ),
      )),
    );
  }
}
