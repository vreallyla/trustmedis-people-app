import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

abstract class AnnounceDetailVars {
  static String title = 'Detil Pengumuman';

  static Map<String, Color> labelTextColors = {
    'LOW': MColors.indigo.l6,
    'MEDIUM': MColors.green.l6,
    'HIGH': MColors.yellow.l6,
    'IMPORTANT': MColors.red.l8,
  };
  static Map<String, Color> labelBgColors = {
    'LOW': MColors.indigo.l0,
    'MEDIUM': MColors.green.l0,
    'HIGH': MColors.yellow.l0,
    'IMPORTANT': MColors.red.l1,
  };
}
