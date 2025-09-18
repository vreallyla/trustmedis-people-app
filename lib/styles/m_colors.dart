import 'package:flutter/material.dart';

Map<String, dynamic> defaultColors = {
  'authBg': const Color(0xFF8E8E8E),
  'appbarBg': const Color(0xFF8E8E8E),
  'imgBg': const Color(0xFFD2D2D2),
  'authFooter': Colors.white,
  'btnPrimary': Colors.black,
  'btnSecondary': Colors.white,
  'textPrimary': Colors.white,
};

/// every properties contains [MColorShades] Class
abstract class MColors {
  static final MColorShades primary = MColorShades(
    l0: const Color(0xFFF4FBFD),
    l1: const Color(0xFFE4F4FB),
    l2: const Color(0xFFCAE9F7),
    l3: const Color(0xFF98D0F0),
    l4: const Color(0xFF5FA3D4),
    l5: const Color(0xFF3472A9),
    l6: const Color(0xFF093B70),
    l7: const Color(0xFF062D60),
    l8: const Color(0xFF042250),
    l9: const Color(0xFF021740),
  );

  static final MColorShades secondary = MColorShades(
    l0: const Color(0xFFFFFCF3),
    l1: const Color(0xFFFFF9E8),
    l2: const Color(0xFFFEF4D1),
    l3: const Color(0xFFFDE7A4),
    l4: const Color(0xFFFAD576),
    l5: const Color(0xFFF6C254),
    l6: const Color(0xFFF0A61E),
    l7: const Color(0xFFCE8615),
    l8: const Color(0xFFAC690F),
    l9: const Color(0xFF8B4F09),
  );

  static final MColorShades accent = MColorShades(
    l0: const Color(0xFFF4FEF5),
    l1: const Color(0xFFE9FDEC),
    l2: const Color(0xFFD4FBDA),
    l3: const Color(0xFFAAF7BF),
    l4: const Color(0xFF7BE9A4),
    l5: const Color(0xFF57D492),
    l6: const Color(0xFF28B87A),
    l7: const Color(0xFF1D9E73),
    l8: const Color(0xFF14846A),
    l9: const Color(0xFF0C6A5E),
  );

  // DARK COLOR
  static final MColorShades dark = MColorShades(
    l0: const Color(0xFFC1C2C5),
    l1: const Color(0xFFA6A7AB),
    l2: const Color(0xFF909296),
    l3: const Color(0xFF5c5f66),
    l4: const Color(0xFF373A40),
    l5: const Color(0xFF2C2E33),
    l6: const Color(0xFF25262b),
    l7: const Color(0xFF1A1B1E),
    l8: const Color(0xFF141517),
    l9: const Color(0xFF101113),
  );

  // GREY COLOR
  static final MColorShades grey = MColorShades(
    l0: const Color(0xFFf8f9fa),
    l1: const Color(0xFFf1f3f5),
    l2: const Color(0xFFe9ecef),
    l3: const Color(0xFFdee2e6),
    l4: const Color(0xFFced4da),
    l5: const Color(0xFFadb5bd),
    l6: const Color(0xFF868e96),
    l7: const Color(0xFF495057),
    l8: const Color(0xFF343a40),
    l9: const Color(0xFF212529),
  );

  // GREEN IHC COLOR
  /// color available: [MColorShades.l0], [MColorShades.l1], [MColorShades.l2], [MColorShades.l3]
  // static final MColorShades greenIHC = MColorShades(
  //   l0: const Color(0xFFF8FDEF),
  //   l1: const Color(0xFFF1FCDF),
  //   l2: const Color(0xFFE0F9BF),
  //   l3: const Color(0xFFC4EC9B),
  //   l4: const Color(0xFFA6DB7C),
  //   l5: const Color(0xFF7EC353),
  //   l6: const Color(0xFF5FA73C),
  //   l7: const Color(0xFF438C29),
  //   l8: const Color(0xFF2C711A),
  //   l9: const Color(0xFF1B5D0F),
  // );
  static final MColorShades greenIHC = MColorShades(
    l0: const Color(0xFFF4FEF5),
    l1: const Color(0xFFE9FDEC),
    l2: const Color(0xFFD4FBDA),
    l3: const Color(0xFFAAF7BF),
    l4: const Color(0xFF7BE9A4),
    l5: const Color(0xFF57D492),
    l6: const Color(0xFF28B87A),
    l7: const Color(0xFF1D9E73),
    l8: const Color(0xFF14846A),
    l9: const Color(0xFF0C6A5E),
  );

  // BLUE IHC COLOR
  /// color available: [MColorShades.l0], [MColorShades.l1], [MColorShades.l2], [MColorShades.l3]
  // static final MColorShades blueIHC = MColorShades(
  //   l0: const Color(0xFFE7F4FB),
  //   l1: const Color(0xFFD0E9F8),
  //   l2: const Color(0xFFA3D0F2),
  //   l3: const Color(0xFF6FA6D8),
  //   l4: const Color(0xFF4579B2),
  //   l5: const Color(0xFF18457F),
  //   l6: const Color(0xFF11356D),
  //   l7: const Color(0xFF0C275B),
  //   l8: const Color(0xFF071B49),
  //   l9: const Color(0xFF04133C),
  // );
  static final MColorShades blueIHC = MColorShades(
    l0: const Color(0xFFF4FBFD),
    l1: const Color(0xFFE4FEFB),
    l2: const Color(0xFFCAE9F7),
    l3: const Color(0xFF98D0F0),
    l4: const Color(0xFF5FA3D4),
    l5: const Color(0xFF3472A9),
    l6: const Color(0xFF093B70),
    l7: const Color(0xFF062D60),
    l8: const Color(0xFF042250),
    l9: const Color(0xFF021740),
  );

  // RED COLOR
  static final MColorShades red = MColorShades(
    l0: const Color(0xFFfff5f5),
    l1: const Color(0xFFffe3e3),
    l2: const Color(0xFFffc9c9),
    l3: const Color(0xFFffa8a8),
    l4: const Color(0xFFff8787),
    l5: const Color(0xFFff6b6b),
    l6: const Color(0xFFfa5252),
    l7: const Color(0xFFf03e3e),
    l8: const Color(0xFFe03131),
    l9: const Color(0xFFc92a2a),
  );

  // GREEN COLOR
  static final MColorShades green = MColorShades(
    l0: const Color(0xFFebfbee),
    l1: const Color(0xFFd3f9d8),
    l2: const Color(0xFFb2f2bb),
    l3: const Color(0xFF8ce99a),
    l4: const Color(0xFF69db7c),
    l5: const Color(0xFF51cf66),
    l6: const Color(0xFF40c057),
    l7: const Color(0xFF37b24d),
    l8: const Color(0xFF2f9e44),
    l9: const Color(0xFF2b8a3e),
  );

  // BLUE COLOR
  static final MColorShades blue = MColorShades(
    l0: const Color(0xFFE4F4FB),
    l1: const Color(0xFFCAE9F7),
    l2: const Color(0xFF98D0F0),
    l3: const Color(0xFF5FA3D4),
    l4: const Color(0xFF3472A9),
    l5: const Color(0xFF093B70),
    l6: const Color(0xFF062D60),
    l7: const Color(0xFF042250),
    l8: const Color(0xFF021740),
    l9: const Color(0xFF011035),
  );

  // CYAN COLOR
  static final MColorShades cyan = MColorShades(
    l0: const Color(0xFFe3fafc),
    l1: const Color(0xFFc5f6fa),
    l2: const Color(0xFF99e9f2),
    l3: const Color(0xFF66d9e8),
    l4: const Color(0xFF3bc9db),
    l5: const Color(0xFF22b8cf),
    l6: const Color(0xFF15aabf),
    l7: const Color(0xFF1098ad),
    l8: const Color(0xFF0c8599),
    l9: const Color(0xFF0b7285),
  );

  // INDIGO COLOR
  static final MColorShades indigo = MColorShades(
    l0: const Color(0xFFedf2ff),
    l1: const Color(0xFFdbe4ff),
    l2: const Color(0xFFbac8ff),
    l3: const Color(0xFF91a7ff),
    l4: const Color(0xFF748ffc),
    l5: const Color(0xFF5c7cfa),
    l6: const Color(0xFF4c6ef5),
    l7: const Color(0xFF4263eb),
    l8: const Color(0xFF3b5bdb),
    l9: const Color(0xFF364fc7),
  );

  // GRAPE COLOR
  static final MColorShades grape = MColorShades(
    l0: const Color(0xFFf8f0fc),
    l1: const Color(0xFFf3d9fa),
    l2: const Color(0xFFeebefa),
    l3: const Color(0xFFe599f7),
    l4: const Color(0xFFda77f2),
    l5: const Color(0xFFcc5de8),
    l6: const Color(0xFFbe4bdb),
    l7: const Color(0xFFae3ec9),
    l8: const Color(0xFF9c36b5),
    l9: const Color(0xFF862e9c),
  );

  // YELLOW COLOR
  static final MColorShades yellow = MColorShades(
    l0: const Color(0xFFfff9db),
    l1: const Color(0xFFfff3bf),
    l2: const Color(0xFFffec99),
    l3: const Color(0xFFffe066),
    l4: const Color(0xFFffd43b),
    l5: const Color(0xFFfcc419),
    l6: const Color(0xFFfab005),
    l7: const Color(0xFFf59f00),
    l8: const Color(0xFFf08c00),
    l9: const Color(0xFFe67700),
  );

  // ORANGE COLOR
  static final MColorShades orange = MColorShades(
    l0: const Color(0xFFfff4e6),
    l1: const Color(0xFFffe8cc),
    l2: const Color(0xFFffd8a8),
    l3: const Color(0xFFffc078),
    l4: const Color(0xFFffa94d),
    l5: const Color(0xFFff922b),
    l6: const Color(0xFFfd7e14),
    l7: const Color(0xFFf76707),
    l8: const Color(0xFFe8590c),
    l9: const Color(0xFFd9480f),
  );

  // TEAL COLOR
  static final MColorShades teal = MColorShades(
    l0: const Color(0xFFe6fcf5),
    l1: const Color(0xFFc3fae8),
    l2: const Color(0xFF96f2d7),
    l3: const Color(0xFF63e6be),
    l4: const Color(0xFF38d9a9),
    l5: const Color(0xFF20c997),
    l6: const Color(0xFF12b886),
    l7: const Color(0xFF0ca678),
    l8: const Color(0xFF099268),
    l9: const Color(0xFF087f5b),
  );

  // VIOLET COLOR
  static final MColorShades violet = MColorShades(
    l0: const Color(0xFFf3f0ff),
    l1: const Color(0xFFe5dbff),
    l2: const Color(0xFFd0bfff),
    l3: const Color(0xFFb197fc),
    l4: const Color(0xFF9775fa),
    l5: const Color(0xFF845ef7),
    l6: const Color(0xFF7950f2),
    l7: const Color(0xFF7048e8),
    l8: const Color(0xFF6741d9),
    l9: const Color(0xFF5f3dc4),
  );
}

/// COLOR SHADE OF [MColors] CLASS
class MColorShades {
  final Color l0;
  final Color l1;
  final Color l2;
  final Color l3;
  final Color l4;
  final Color l5;
  final Color l6;
  final Color l7;
  final Color l8;
  final Color l9;

  MColorShades({
    this.l0 = const Color(0xFFFFFFFF),
    this.l1 = const Color(0xFFFFFFFF),
    this.l2 = const Color(0xFFFFFFFF),
    this.l3 = const Color(0xFFFFFFFF),
    this.l4 = const Color(0xFFFFFFFF),
    this.l5 = const Color(0xFFFFFFFF),
    this.l6 = const Color(0xFFFFFFFF),
    this.l7 = const Color(0xFFFFFFFF),
    this.l8 = const Color(0xFFFFFFFF),
    this.l9 = const Color(0xFFFFFFFF),
  });
}
