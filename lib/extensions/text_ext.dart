import 'package:flutter/material.dart';

extension TextStyleHelpers on TextStyle {
  TextStyle get bold => copyWith(fontWeight: FontWeight.bold);
  TextStyle get white => copyWith(color: Colors.white);
  TextStyle get grey => copyWith(color: Colors.grey);
  TextStyle get italic => copyWith(fontStyle: FontStyle.italic);
  TextStyle letterSpace(double value) => copyWith(letterSpacing: value);

  // shadows: const [
  //                               Shadow(
  //                                 offset: Offset(3.0, 3.0),
  //                                 blurRadius: 3.0,
  //                                 color: Colors.grey,
  //                               ),
  //                             ]
}
