import 'package:flutter/material.dart';

class ButtonTextSecondary extends StatelessWidget {
  const ButtonTextSecondary(
      {super.key, required this.buttonText, this.onPressed});

  final String buttonText;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      child: Text(
        buttonText,
        style:
            const TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
      ),
    );
  }
}
