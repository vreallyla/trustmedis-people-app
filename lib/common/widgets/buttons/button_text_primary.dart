import 'package:flutter/material.dart';

class ButtonTextPrimary extends StatelessWidget {
  const ButtonTextPrimary(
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
            const TextStyle(fontWeight: FontWeight.w600, color: Colors.black87),
      ),
    );
  }
}
