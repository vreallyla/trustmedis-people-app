enum ToastMessageType {
  primary,
  success,
  information,
  warning,
  error,
  fcmInfo,
  fcmSuccess,
  fcmError
}

class ToastMessageModel {
  final ToastMessageType typeMsg;
  final String? title;
  final String? iconSvgPath;
  final String? imgUrl;
  final String message;
  final int ms;
  final void Function()? onTap;
  final bool canClose;

  const ToastMessageModel({
    this.typeMsg = ToastMessageType.primary,
    this.title,
    this.iconSvgPath,
    this.imgUrl,
    required this.message,
    this.ms = 2500,
    this.onTap,
    this.canClose = true,
  });
}
