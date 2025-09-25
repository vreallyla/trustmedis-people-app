import 'dart:async';

import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/queries/r_activity_log_query.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/graphql_helpers.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_model.dart';

enum ActivityLogAttendanceStatus {
  hadir,
  absen,
  dispensasi,
  liburCuti,
}

class ActivityLogController extends GetxController {
  final Rx<DateTime> focusMonth =
      DateTime(DateTime.now().year, DateTime.now().month).obs;
  final RxBool loading = true.obs;
  final Rx<DateTime?> selectedDate = Rx<DateTime?>(DateTime.now());
  final Rx<ActivityLogCalendarRecap?> recap =
      Rx<ActivityLogCalendarRecap?>(null);

  final RxMap<DateTime, ActivityLogAttendanceStatus> attendanceStatus =
      <DateTime, ActivityLogAttendanceStatus>{}.obs;

  final authC = Get.find<AuthCredentialController>();

  final gql = GraphQLHelper();

  final RxList<DateTime> monthDays = <DateTime>[].obs;

  final RxList<ActivityLogAttendanceStatus> filterStatus =
      <ActivityLogAttendanceStatus>[].obs;

  final Rx<ActivityLogCalendarDay?> selectedDay =
      Rx<ActivityLogCalendarDay?>(null);

  Timer? _fetchTimer;
  Timer? _autoRefreshTimer;
  bool _isFetching = false;

  @override
  void onInit() {
    super.onInit();
    _updateMonthDays();
    _debouncedFetch();
    _startAutoRefresh();
  }

  @override
  void onClose() {
    _fetchTimer?.cancel();
    _autoRefreshTimer?.cancel();
    super.onClose();
  }

  void goToPreviousMonth() {
    final current = focusMonth.value;
    focusMonth.value = DateTime(current.year, current.month - 1);
    _syncSelectedDate();
  }

  void goToNextMonth() {
    final current = focusMonth.value;
    focusMonth.value = DateTime(current.year, current.month + 1);
    _syncSelectedDate();
  }

  void selectMonth(DateTime date) {
    focusMonth.value = DateTime(date.year, date.month);
    _syncSelectedDate();
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
    _updateSelectedDay();
    _debouncedFetch();
  }

  ActivityLogAttendanceStatus? statusFor(DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    return attendanceStatus[normalized];
  }

  bool isActiveMonth(DateTime date) {
    final current = focusMonth.value;
    return date.year == current.year && date.month == current.month;
  }

  bool isSelectedDate(DateTime date) {
    final selected = selectedDate.value;
    if (selected == null) return false;
    return date.year == selected.year &&
        date.month == selected.month &&
        date.day == selected.day;
  }

  void _syncSelectedDate() {
    final focus = focusMonth.value;
    final selected = selectedDate.value;
    final now = DateTime.now();
    final lastDay = DateTime(focus.year, focus.month + 1, 0).day;

    _updateMonthDays();

    int day;
    if (selected == null) {
      day = (now.year == focus.year && now.month == focus.month) ? now.day : 1;
    } else {
      day = selected.day;
    }

    if (day > lastDay) {
      day = lastDay;
    }
    if (day < 1) {
      day = 1;
    }

    selectedDate.value = DateTime(focus.year, focus.month, day);
    _updateSelectedDay();
    _debouncedFetch();
  }

  Future<void> getData({bool showLoading = true}) async {
    if (_isFetching) return;
    _isFetching = true;
    if (showLoading) loading.value = true;
    try {
      final rangeDate = getMonthGridRange(reference: focusMonth.value);
      final startDate = dateParseToYmd(rangeDate['startDate']);
      final endDate = dateParseToYmd(rangeDate['endDate']);

      final fetch = await gql.run(
        RActivityLogQuery.reqList,
        showQuery: true,
        showError: true,
        variables: {
          'input': {
            'employeeId': authC.vars.value.employeeId,
            'startDate': startDate,
            'endDate': endDate,
          }
        },
      );

      if (fetch == null) {
        throw Exception('Data tidak ditemukan');
      }

      if (fetch['__typename'] != 'CalendarRecapDto') {
        throw Exception('Data tidak valid');
      }

      final parsed = ActivityLogCalendarRecap.fromJson(fetch);
      recap.value = parsed;
      _updateAttendanceFromRecap(parsed);
      _updateSelectedDay();
    } catch (err) {
      if (GetKeys.checkError(err)) {
        if (showLoading) loading.value = false;
        _isFetching = false;
        return;
      }
      _isFetching = false;
      rethrow;
    }
    if (showLoading) {
      await Future.delayed(const Duration(milliseconds: 500));
      loading.value = false;
    }
    _isFetching = false;
  }

  void _updateSelectedDay() {
    final recapData = recap.value;
    final selected = selectedDate.value;
    if (recapData == null || selected == null) {
      selectedDay.value = null;
      return;
    }

    selectedDay.value = recapData.days.firstWhereOrNull(
      (day) {
        final date = day.date;
        if (date == null) return false;
        return date.year == selected.year &&
            date.month == selected.month &&
            date.day == selected.day;
      },
    );
  }

  void _updateMonthDays() {
    monthDays.assignAll(
      buildMonthGrid(
        year: focusMonth.value.year,
        month: focusMonth.value.month,
        firstWeekday: DateTime.sunday,
      ),
    );
  }

  void _debouncedFetch() {
    _fetchTimer?.cancel();
    _fetchTimer = Timer(const Duration(milliseconds: 500), () {
      getData();
    });
  }

  void _startAutoRefresh() {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (!loading.value) {
        getData(showLoading: false);
      }
    });
  }

  void _updateAttendanceFromRecap(ActivityLogCalendarRecap data) {
    final map = <DateTime, ActivityLogAttendanceStatus>{};

    for (final day in data.days) {
      final date = day.date;
      if (date == null) continue;

      final status = _resolveStatus(day);
      if (status != null) {
        map[DateTime(date.year, date.month, date.day)] = status;
      }
    }

    if (map.isNotEmpty) {
      attendanceStatus.assignAll(map);
    } else {
      attendanceStatus.clear();
    }
  }

  ActivityLogAttendanceStatus? _resolveStatus(ActivityLogCalendarDay day) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = day.date;

    if (date != null &&
        (DateTime(date.year, date.month, date.day).isAfter(today) &&
            day.type == 'absent')) {
      return null;
    }

    if (day.type == 'absent') return ActivityLogAttendanceStatus.absen;
    if (day.type == 'attend') return ActivityLogAttendanceStatus.hadir;
    if (day.type == 'dispen') return ActivityLogAttendanceStatus.dispensasi;
    if (day.type == 'holiday' || day.type == 'leave') {
      return ActivityLogAttendanceStatus.liburCuti;
    }

    return null;
  }
}
