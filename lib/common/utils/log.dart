// ignore_for_file: avoid_print

import 'package:trustmedis_careezy/common/constants/config.dart';

class Logger {
  bool isDev = Config.isDev;

  void info(dynamic message, {String? title}) {
    if (!isDev) return;

    print(
        '\x1B[33m======================================================\x1B[0m');
    print(
        '\x1B[33m---------------------- info log ----------------------\x1B[0m');

    print(
        '\x1B[33m======================================================\x1B[0m');

    if (title != null) {
      print('\x1B[33m${title.toUpperCase()}\x1B[0m');
      print(
          '\x1B[33m======================================================\x1B[0m');
    }

    message.toString().split("\n").forEach((msg) {
      print("\x1B[36m$msg\x1B[0m");
    });

    print(
        '\x1B[33m------------------------------------------------------\x1B[0m');
  }

  void error(dynamic message, {String? title}) {
    if (!isDev) return;

    print(
        '\x1B[31m=======================================================\x1B[0m');
    print(
        '\x1B[31m---------------------- error log ----------------------\x1B[0m');
    print(
        '\x1B[31m=======================================================\x1B[0m');

    if (title != null) {
      print('\x1B[31m${title.toUpperCase()}\x1B[0m');
      print(
          '\x1B[31m======================================================\x1B[0m');
    }

    message.toString().split("\n").forEach((msg) {
      print("\x1B[33m$msg\x1B[0m");
    });

    print(
        '\x1B[31m-------------------------------------------------------\x1B[0m');
  }
}
