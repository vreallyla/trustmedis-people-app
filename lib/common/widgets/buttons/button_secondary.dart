import 'package:flutter/material.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ButtonSecondary extends StatelessWidget {
  const ButtonSecondary(
      {Key? key,
      required this.textButton,
      this.width,
      this.isLoading = false,
      required this.onPressed,
      this.py = 0})
      : super(key: key);

  final String textButton;
  final double? width;
  final double py;
  final bool isLoading;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    // ignore: non_constant_identifier_names
    ElevatedButton Button = ElevatedButton(
        style: ButtonStyle(
            shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            )),
            backgroundColor: MaterialStateColor.resolveWith(
                (states) => defaultColors['btnSecondary'])),
        onPressed: onPressed,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: py),
          child: Text(
            isLoading ? 'Loading...' : textButton,
            style: const TextStyle(
                color: Colors.black87,
                letterSpacing: 1.5,
                wordSpacing: 2,
                fontSize: 16),
          ),
        ));

    return width == null
        ? SizedBox(
            child: Button,
          )
        : SizedBox(
            width: width,
            child: Button,
          );
  }
}
