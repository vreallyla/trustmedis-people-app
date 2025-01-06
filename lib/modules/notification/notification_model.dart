import 'package:flutter/material.dart';

enum NotificationEnum { attendance, others }

class NotificationModel {
  final String title;
  final String? subtitle;
  final String? icon;
  final Color? iconBgColor;
  final Color? iconColor;
  final NotificationEnum type;

  NotificationModel({
    required this.title,
    this.subtitle,
    this.icon,
    this.iconBgColor,
    this.iconColor,
    required this.type,
  });
}
