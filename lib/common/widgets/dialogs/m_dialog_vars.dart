import 'package:get/get.dart';

class MDialogVars {
  final height = Get.height;
  final width = Get.width;

  final double borderRadius = 20;

  final double paddingDefault = 24;

  double getWidth() {
    return width > 450
        ? 410
        : width < 320
            ? width - 30
            : width - 60;
  }

  double getHeight(String title, String message) {
    const double defaultHeight = 216;
    final double titleHeight =
        double.parse((title.length / 36).ceil().toString()) * 40;
    final double messageHeight =
        double.parse((message.length / 46).ceil().toString()) * 36;

    return defaultHeight + titleHeight + messageHeight;
  }
}
