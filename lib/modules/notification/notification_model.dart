import 'package:flutter/material.dart';

enum NotificationEnum { attendance, announcement, others }

class NotificationModel {
  final String id;
  final String title;
  final String? subtitle;
  final String? icon;
  final Color? iconBgColor;
  final Color? iconColor;
  final NotificationEnum type;

  NotificationModel({
    required this.id,
    required this.title,
    this.subtitle,
    this.icon,
    this.iconBgColor,
    this.iconColor,
    required this.type,
  });
}
