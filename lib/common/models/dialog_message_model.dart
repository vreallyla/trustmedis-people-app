import 'package:flutter/material.dart';

enum DialogMessageType { common, error, success }

class DialogMessageModel {
  final DialogMessageType typeMsg;
  final String? title;
  final String? iconSvgPath;
  final String message;
  final int ms;
  final bool canClose;
  final Widget? buttonChild;
  final void Function()? onConfirmed;

  const DialogMessageModel({
    this.typeMsg = DialogMessageType.common,
    this.title,
    this.iconSvgPath,
    required this.message,
    this.ms = 2500,
    this.canClose = true,
    this.onConfirmed,
    this.buttonChild,
  });

  Map<String, dynamic> toMap() {
    return {
      'typeMsg': typeMsg,
      'title': title,
      'message': message,
      'ms': ms,
      'canClose': canClose,
      'onConfirmed': 'onConfirmed',
    };
  }

  @override
  toString() {
    return toMap().toString();
  }
}
