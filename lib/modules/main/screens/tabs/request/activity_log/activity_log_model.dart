import 'dart:ui';

class ActivityLogCalendarLegendStyle {
  const ActivityLogCalendarLegendStyle({
    required this.label,
    required this.message,
    required this.icon,
    required this.indicatorColor,
    required this.backgroundColor,
  });

  final String label;
  final String message;
  final String icon;
  final Color indicatorColor;
  final Color backgroundColor;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'label': label,
      'message': message,
      'icon': icon,
      'indicatorColor': indicatorColor.value,
      'backgroundColor': backgroundColor.value,
    };
  }
}

class ActivityLogCalendarRecap {
  ActivityLogCalendarRecap({
    required this.days,
    this.startDate,
    this.endDate,
  });

  final List<ActivityLogCalendarDay> days;
  final DateTime? startDate;
  final DateTime? endDate;

  factory ActivityLogCalendarRecap.fromJson(Map<String, dynamic> json) {
    return ActivityLogCalendarRecap(
      startDate: _parseDate(json['startDate']),
      endDate: _parseDate(json['endDate']),
      days: (json['days'] as List<dynamic>? ?? [])
          .map(
            (day) => ActivityLogCalendarDay.fromJson(
              (day ?? <String, dynamic>{}) as Map<String, dynamic>,
            ),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'days': days.map((day) => day.toJson()).toList(),
    };

    data.removeWhere((_, value) => value == null);
    return data;
  }
}

class ActivityLogCalendarDay {
  ActivityLogCalendarDay({
    this.date,
    this.type,
    this.absent,
    this.attend,
    this.dispen,
    this.holiday,
    this.leave,
    this.overtime,
    this.shift,
  });

  final DateTime? date;
  final String? type;
  final ActivityLogCalendarEntry? absent;
  final ActivityLogCalendarEntry? attend;
  final ActivityLogCalendarEntry? dispen;
  final ActivityLogCalendarEntry? holiday;
  final ActivityLogCalendarEntry? leave;
  final ActivityLogCalendarEntry? overtime;
  final ActivityLogCalendarShift? shift;

  factory ActivityLogCalendarDay.fromJson(Map<String, dynamic> json) {
    return ActivityLogCalendarDay(
      date: _parseDate(json['date']),
      type: json['type'] as String?,
      absent: ActivityLogCalendarEntry.fromNullableJson(json['absent']),
      attend: ActivityLogCalendarEntry.fromNullableJson(json['attend']),
      dispen: ActivityLogCalendarEntry.fromNullableJson(json['dispen']),
      holiday: ActivityLogCalendarEntry.fromNullableJson(json['holiday']),
      leave: ActivityLogCalendarEntry.fromNullableJson(json['leave']),
      overtime: ActivityLogCalendarEntry.fromNullableJson(json['overtime']),
      shift: ActivityLogCalendarShift.fromNullableJson(json['shift']),
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'date': date?.toIso8601String(),
      'type': type,
      'absent': absent?.toJson(),
      'attend': attend?.toJson(),
      'dispen': dispen?.toJson(),
      'holiday': holiday?.toJson(),
      'leave': leave?.toJson(),
      'overtime': overtime?.toJson(),
      'shift': shift?.toJson(),
    };

    data.removeWhere((_, value) => value == null);
    return data;
  }
}

class ActivityLogCalendarEntry {
  ActivityLogCalendarEntry({
    this.id,
    this.name,
    this.description,
    this.locationIn,
    this.locationOut,
    this.startDateTime,
    this.endDateTime,
    this.startTime,
    this.endTime,
  });

  final String? id;
  final String? name;
  final String? description;
  final String? locationIn;
  final String? locationOut;
  final DateTime? startDateTime;
  final DateTime? endDateTime;
  final String? startTime;
  final String? endTime;

  factory ActivityLogCalendarEntry.fromJson(Map<String, dynamic> json) {
    return ActivityLogCalendarEntry(
      id: json['id']?.toString(),
      name: json['name'] as String?,
      description: json['description'] as String?,
      locationIn: json['locationIn'] as String?,
      locationOut: json['locationOut'] as String?,
      startDateTime: _parseDate(json['startDateTime']),
      endDateTime: _parseDate(json['endDateTime']),
      startTime: json['startTime'] as String?,
      endTime: json['endTime'] as String?,
    );
  }

  static ActivityLogCalendarEntry? fromNullableJson(dynamic source) {
    if (source is Map<String, dynamic>) {
      return ActivityLogCalendarEntry.fromJson(source);
    }
    if (source is List && source.isNotEmpty) {
      final first = source.first;
      if (first is Map<String, dynamic>) {
        return ActivityLogCalendarEntry.fromJson(first);
      }
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'locationIn': locationIn,
      'locationOut': locationOut,
      'startDateTime': startDateTime?.toIso8601String(),
      'endDateTime': endDateTime?.toIso8601String(),
      'startTime': startTime,
      'endTime': endTime,
    };

    data.removeWhere((_, value) => value == null);
    return data;
  }
}

class ActivityLogCalendarShift {
  ActivityLogCalendarShift({
    this.id,
    this.name,
    this.startBreak,
    this.endBreak,
  });

  final String? id;
  final String? name;
  final String? startBreak;
  final String? endBreak;

  factory ActivityLogCalendarShift.fromJson(Map<String, dynamic> json) {
    return ActivityLogCalendarShift(
      id: json['id']?.toString(),
      name: json['name'] as String?,
      startBreak: json['startBreak'] as String?,
      endBreak: json['endBreak'] as String?,
    );
  }

  static ActivityLogCalendarShift? fromNullableJson(dynamic source) {
    if (source is Map<String, dynamic>) {
      return ActivityLogCalendarShift.fromJson(source);
    }
    if (source is List && source.isNotEmpty) {
      final first = source.first;
      if (first is Map<String, dynamic>) {
        return ActivityLogCalendarShift.fromJson(first);
      }
    }
    return null;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{
      'id': id,
      'name': name,
      'startBreak': startBreak,
      'endBreak': endBreak,
    };

    data.removeWhere((_, value) => value == null);
    return data;
  }
}

DateTime? _parseDate(dynamic value) {
  if (value is String && value.isNotEmpty) {
    return DateTime.tryParse(value);
  }
  return null;
}
