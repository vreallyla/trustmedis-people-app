enum DialogConfirmType { common, error }

class DialogConfirmModel {
  final DialogConfirmType typeMsg;
  final String? title;
  final String? iconSvgPath;
  final String message;
  final String buttonTextConfirm;
  final String buttonTextCancel;
  final bool isDanger;
  final void Function()? onConfirmed;

  const DialogConfirmModel({
    this.typeMsg = DialogConfirmType.common,
    this.title,
    this.iconSvgPath,
    required this.message,
    this.isDanger = false,
    this.onConfirmed,
    this.buttonTextConfirm = 'Confirm',
    this.buttonTextCancel = 'Cancel',
  });

  Map<String, dynamic> toMap() {
    return {
      'typeMsg': typeMsg,
      'title': title,
      'message': message,
      'onConfirmed': onConfirmed,
    };
  }

  @override
  toString() {
    return toMap().toString();
  }
}
