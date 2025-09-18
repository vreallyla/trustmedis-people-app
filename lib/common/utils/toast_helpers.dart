import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/assets.dart';
import 'package:trustmedis_careezy/common/models/toast_message_model.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:trustmedis_careezy/common/widgets/image_network.dart';
import 'package:trustmedis_careezy/common/widgets/spacing/models/m_spacing_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/typography_model.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ToastHelpers {
  final double paddingDefault = spacingList[SpacingLevel.l2]!;

  void run(ToastMessageModel model) async {
    Logger().info('run snackbar');
    Get.showSnackbar(GetSnackBar(
      onTap: (_) {
        Get.back();
        if (model.onTap != null) {
          model.onTap!();
        }
      },
      borderColor: getBorderColor(model.typeMsg),
      borderWidth: 1,
      margin: EdgeInsets.all(paddingDefault),
      duration: const Duration(seconds: 3),
      titleText: MText(
        isBold: true,
        text: getTitle(model.typeMsg, model.title),
        color: getBgColor2(model.typeMsg),
      ),
      messageText: MText(
        text: model.message,
        color: typographyLightColor,
        level: MTextLevel.xs,
      ),
      dismissDirection: DismissDirection.vertical,
      animationDuration: const Duration(milliseconds: 250),
      padding: EdgeInsets.only(
          top: paddingDefault,
          bottom: paddingDefault,
          right: paddingDefault,
          left: paddingDefault + paddingDefault / 1.5),
      snackPosition: SnackPosition.TOP,
      borderRadius: 10,
      backgroundColor: getBgColor(model.typeMsg),
      icon: Padding(
        padding:
            EdgeInsets.only(left: paddingDefault, right: paddingDefault / 1.5),
        child: model.imgUrl != null
            ? ImageNetwork(
                imageUrl: model.imgUrl!,
                height: 40,
                width: 40,
                isHalfRounded: true,
              )
            : Container(
                padding: EdgeInsets.all(spacingList[SpacingLevel.l1]!),
                decoration: BoxDecoration(
                  color: getBgColor2(model.typeMsg),
                  borderRadius: const BorderRadius.all(
                    Radius.circular(8),
                  ),
                ),
                height: 40,
                width: 40,
                child: getIcon(model.typeMsg),
              ),
      ),
    ));
  }

  Color getBgColor(ToastMessageType type) {
    if ([ToastMessageType.success, ToastMessageType.fcmSuccess]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.green.l1;
    }
    if ([ToastMessageType.information, ToastMessageType.fcmInfo]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.indigo.l0;
    }
    if (type == ToastMessageType.fcmInfo) return MColors.indigo.l0;
    if (type == ToastMessageType.warning) return MColors.yellow.l0;
    if ([ToastMessageType.error, ToastMessageType.fcmError]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.red.l1;
    }

    return MColors.primary.l0;
  }

  Color getBgColor2(ToastMessageType type) {
    if ([ToastMessageType.success, ToastMessageType.fcmSuccess]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.green.l5;
    }
    if ([ToastMessageType.information, ToastMessageType.fcmInfo]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.indigo.l5;
    }
    if (type == ToastMessageType.warning) return MColors.yellow.l6;
    if ([ToastMessageType.error, ToastMessageType.fcmError]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.red.l6;
    }

    return MColors.primary.l6;
  }

  Color getBorderColor(ToastMessageType type) {
    if ([ToastMessageType.success, ToastMessageType.fcmSuccess]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.green.l4;
    }
    if ([ToastMessageType.information, ToastMessageType.fcmInfo]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.indigo.l4;
    }
    if (type == ToastMessageType.warning) return MColors.yellow.l4;
    if ([ToastMessageType.error, ToastMessageType.fcmError]
        .where((e) => e == type)
        .isNotEmpty) {
      return MColors.red.l4;
    }

    return MColors.primary.l3;
  }

  String getTitle(ToastMessageType type, String? title) {
    if (title != null) return title;
    if ([ToastMessageType.success, ToastMessageType.fcmSuccess]
        .where((e) => e == type)
        .isNotEmpty) {
      return GetUtils.capitalize('Berhasil')!;
    }
    if ([ToastMessageType.information, ToastMessageType.fcmInfo]
        .where((e) => e == type)
        .isNotEmpty) {
      return GetUtils.capitalize('Informasi')!;
    }
    if (type == ToastMessageType.warning) {
      return GetUtils.capitalize('Peringatan')!;
    }
    if ([ToastMessageType.error, ToastMessageType.fcmError]
        .where((e) => e == type)
        .isNotEmpty) {
      return GetUtils.capitalize('error')!;
    }

    return GetUtils.capitalize('primary')!;
  }

  Widget getIcon(ToastMessageType type) {
    if ([ToastMessageType.success, ToastMessageType.fcmSuccess]
        .where((e) => e == type)
        .isNotEmpty) {
      return SvgPicture.asset(
        Assets.toastSuccess2,
      );
    }
    if ([ToastMessageType.information].where((e) => e == type).isNotEmpty) {
      return SvgPicture.asset(
        Assets.toastInfo2,
      );
    }
    if (type == ToastMessageType.warning) {
      return SvgPicture.asset(
        Assets.toastWarning2,
      );
    }
    if (type == ToastMessageType.fcmInfo) {
      return SvgPicture.asset(
        Assets.toastInfo3,
      );
    }
    if ([ToastMessageType.error, ToastMessageType.fcmError]
        .where((e) => e == type)
        .isNotEmpty) {
      return SvgPicture.asset(
        Assets.toastError2,
      );
    }
    return SvgPicture.asset(
      Assets.toastPrimary2,
      width: 20,
    );
  }
}
