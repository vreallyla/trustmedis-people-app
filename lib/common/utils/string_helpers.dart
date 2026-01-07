import 'dart:math';

abstract class StringHelpers {
  // 90 -> (00:01:30) |  3600 -> 01:00:00 (hideHoursNone = false)
  // 90 -> (01:30) |  3600 -> 01:00:00 (hideHoursNone = true)
  static String secondToReadable({
    required int val,
    bool hideHoursNone = true,
  }) {
    String d({required double v, int? modVal}) {
      int value = v.floor();

      if (modVal != null && v > modVal) {
        value = value % modVal;
      }

      return value.toString().padLeft(2, '0');
    }

    // hours
    double hours = val / 60 / 60;
    double minutes = val / 60;
    double seconds = val.toDouble();

    return "${hours >= 1 && !hideHoursNone ? "${d(v: hours)}:" : ''}${d(v: minutes, modVal: 60)}:${d(v: seconds, modVal: 60)}";
  }

  // 1 -> 1 day | 2 -> 2 days
  static String parseDays(int days) => "$days day${days > 1 ? 's' : ''}";

  // {foo:1,bar:0} -> ?foo=1&bar=0
  static String makeParams(Map<String, dynamic> data) {
    String resp = '';
    bool firstIterrate = true;

    data.forEach((key, value) {
      if (firstIterrate) {
        resp += "?";
        firstIterrate = false;
      } else {
        resp += "&";
      }

      resp += "${key.toString()}=${value.toString()}";
    });

    return resp;
  }

  static String toUcwords(String str) {
    if (str.isEmpty) return str;
    return str.split(' ').map((word) {
      if (word.isEmpty) return '';
      return word[0].toUpperCase() + word.substring(1).toLowerCase();
    }).join(' ');
  }

  static String generateRandomString(int len) {
    var r = Random();
    const _chars =
        'AaBbCcDdEeFfGgHhIiJjKkLlMmNnOoPpQqRrSsTtUuVvWwXxYyZz1234567890';
    return List.generate(len, (index) => _chars[r.nextInt(_chars.length)])
        .join();
  }
}
