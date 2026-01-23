import 'package:flutter/widgets.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_card.dart';

class NotificationParseResult {
  final String title;
  final Widget? titleWidget;
  final String icon;
  final String subtitle;
  final ButtonCardType iconType;
  final Color iconColor;
  final Color iconBgColor;

  NotificationParseResult({
    required this.title,
    required this.titleWidget,
    required this.icon,
    required this.subtitle,

    required this.iconType,
    required this.iconColor,
    required this.iconBgColor,
  });
}
