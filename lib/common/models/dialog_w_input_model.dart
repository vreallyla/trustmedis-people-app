enum DialogWithInputType { common, error }

class DialogWithInputModel {
  final DialogWithInputType typeMsg;
  final String? title;
  final String? iconSvgPath;
  final String message;
  final String label;
  final bool isRequired;
  final String buttonTextConfirm;
  final String buttonTextCancel;
  final bool isDanger;
  final void Function(String value)? onConfirmed;

  const DialogWithInputModel({
    this.typeMsg = DialogWithInputType.common,
    this.title,
    required this.label,
    this.iconSvgPath,
    required this.message,
    this.isDanger = false,
    this.isRequired = false,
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
