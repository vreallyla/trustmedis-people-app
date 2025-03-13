import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ImageSquare extends StatelessWidget {
  const ImageSquare({super.key, this.height = 300});

  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      color: defaultColors['imgBg'],
      child: const Placeholder(strokeWidth: 1),
    );
  }
}
