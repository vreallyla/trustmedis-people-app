import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconify_design/iconify_design.dart';
import 'package:intl/intl.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/widgets/buttons/button_primary.dart';
import 'package:trustmedis_careezy/common/widgets/layouts/bottom_sheet_height_content_canvas.dart';
import 'package:trustmedis_careezy/common/widgets/typography/m_text.dart';
import 'package:trustmedis_careezy/common/widgets/typography/models/m_text_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_vars.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/controller/activity_log_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ActivityLogAttendanceDetailBottomSheet extends StatelessWidget {
  const ActivityLogAttendanceDetailBottomSheet({super.key});

  ActivityLogAttendanceStatus? _selectedStatus(
      ActivityLogController controller) {
    final selected = controller.selectedDate.value;
    if (selected == null) return null;
    return controller.statusFor(selected);
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ActivityLogController>();
    final selected = controller.selectedDate.value ?? DateTime.now();
    final status = _selectedStatus(controller);
    final legend = status != null ? ActivityLogVars.legendStyles[status] : null;
    final day = controller.selectedDay.value;

    final String formattedDate = getCurrentDateWithoutDayWeek(date: selected);

    final List<Widget> details =
        _buildDetailSections(status, day, selected, legend);

    final content = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (legend != null)
          _StatusBanner(
            foregroundColor: legend.indicatorColor,
            label: legend.message.contains('Libur') &&
                    day?.leave != null &&
                    day?.holiday == null
                ? legend.message.replaceFirst('Libur', 'Cuti')
                : legend.message,
            icon: legend.icon,
          ),
        if (legend != null) const SizedBox(height: 16),
        ...details,
      ],
    );

    return XBottomSheetHeightCotentCanvas(
      title: formattedDate,
      withoutPadding: true,
      child: Column(
        children: [
          Container(
            color: MColors.grey.l1,
            padding: const EdgeInsets.all(16),
            child: content,
          ),
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: ButtonPrimary(
              textButton: 'Tutup',
              level: ButtonLevel.md,
              width: double.infinity,
              onPressed: Get.back,
            ),
          ),
        ],
      ),
    );
  }
}

List<Widget> _buildDetailSections(
  ActivityLogAttendanceStatus? status,
  ActivityLogCalendarDay? day,
  DateTime selected,
  ActivityLogCalendarLegendStyle? legend,
) {
  if (day == null ||
      (day.dispen == null &&
          day.attend == null &&
          day.absent == null &&
          day.leave == null &&
          day.holiday == null)) {
    return const [
      _EmptyState(message: 'Belum ada aktivitas untuk tanggal ini.'),
    ];
  }

  switch (status ?? ActivityLogAttendanceStatus.hadir) {
    case ActivityLogAttendanceStatus.hadir:
      return _buildAttendanceSection(day);
    case ActivityLogAttendanceStatus.dispensasi:
      return _buildDispensationSection(day, selected);
    case ActivityLogAttendanceStatus.liburCuti:
      return _buildLeaveOrHolidaySection(day, legend);
    case ActivityLogAttendanceStatus.absen:
      return _buildAbsentSection(day);
  }
}

List<Widget> _buildAttendanceSection(ActivityLogCalendarDay day) {
  final attend = day.attend;
  final shift = day.shift;
  final overtime = day.overtime;
  final dispen = day.dispen;

  final List<Widget> cells = [
    _TimingCard(
      timeLabel: attend != null
          ? _formatTime(attend.startTime, attend.startDateTime)
          : '--:--',
      dateLabel: attend != null
          ? _formatDate(attend.startDateTime)
          : _formatDate(day.date),
      description: attend?.locationIn ?? 'Lokasi presensi masih kosong',
      accentColor: MColors.greenIHC.l8,
      bgColor: MColors.greenIHC.l2,
    ),
    _TimingCard(
      timeLabel: attend != null
          ? _formatTime(attend.endTime, attend.endDateTime)
          : '--:--',
      dateLabel: attend != null
          ? _formatDate(attend.endDateTime)
          : _formatDate(day.date),
      description: attend?.locationOut ?? 'Lokasi Presensi Masuk Kosong',
      accentColor: MColors.red.l6,
      bgColor: MColors.red.l1,
    ),
  ];

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime == null &&
      dispen == null) {
    cells.add(_InfoCard(
        title: 'Istirahat',
        timeRanges: shift.startBreak == null || shift.endBreak == null
            ? 'Tidak dijadwalkan'
            : _combineTime(
                startTime: shift.startBreak,
                endTime: shift.endBreak,
              )));
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime != null &&
      dispen == null) {
    cells.add(_InfoTwinCard(
      title: 'Istirahat',
      timeRanges: shift.startBreak == null || shift.endBreak == null
          ? 'Tidak dijadwalkan'
          : _combineTime(
              startTime: shift.startBreak,
              endTime: shift.endBreak,
            ),
      title2: 'Lembur',
      timeRanges2: _combineTime(
        startTime: overtime.startTime,
        endTime: overtime.endTime,
        startDateTime: overtime.startDateTime,
        endDateTime: overtime.endDateTime,
      ),
      description2: overtime.description,
    ));
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime == null &&
      dispen != null) {
    cells.add(_InfoTwinCard(
      title: 'Istirahat',
      timeRanges: shift.startBreak == null || shift.endBreak == null
          ? 'Tidak dijadwalkan'
          : _combineTime(
              startTime: shift.startBreak,
              endTime: shift.endBreak,
            ),
      title2: dispen.name?.toLowerCase().contains('dispen') == true
          ? dispen.name
          : 'Dispensasi ${dispen.name}',
      timeRanges2: _combineTime(
        startTime: dispen.startTime,
        endTime: dispen.endTime,
        startDateTime: dispen.startDateTime,
        endDateTime: dispen.endDateTime,
      ),
      description2: dispen.description,
    ));
  }

  if (dispen != null && overtime != null) {
    cells.add(_InfoTwinCard(
      title: 'Lembur',
      timeRanges: _combineTime(
        startTime: overtime.startTime,
        endTime: overtime.endTime,
        startDateTime: overtime.startDateTime,
        endDateTime: overtime.endDateTime,
      ),
      description: overtime.description,
      title2: dispen.name?.toLowerCase().contains('dispen') == true
          ? dispen.name
          : 'Dispensasi ${dispen.name}',
      timeRanges2: _combineTime(
        startTime: dispen.startTime,
        endTime: dispen.endTime,
        startDateTime: dispen.startDateTime,
        endDateTime: dispen.endDateTime,
      ),
      description2: dispen.description,
    ));
  }

  return [
    Wrap(
      spacing: 12,
      runSpacing: 12,
      children: cells
          .mapIndexed(
            (i, item) => SizedBox(
              width: i > 1
                  ? double.infinity
                  : (MediaQuery.of(Get.context!).size.width - 44) / 2,
              child: item,
            ),
          )
          .toList(),
    ),
  ];
}

List<Widget> _buildDispensationSection(
  ActivityLogCalendarDay day,
  DateTime selected,
) {
  final dispen = day.dispen;
  if (dispen == null) {
    return const [_EmptyState(message: 'Data dispensasi tidak ditemukan.')];
  }

  List<Widget> cells = <Widget>[];

  if (dispen.startTime != null || dispen.endTime != null) {
    cells.add(
      _InfoCard(
        title: dispen.name,
        timeRanges: _combineTime(
          startTime: dispen.startTime,
          endTime: dispen.endTime,
          startDateTime: dispen.startDateTime,
          endDateTime: dispen.endDateTime,
        ),
      ),
    );
  } else {
    cells.add(
      _InfoCard(
        timeRanges: 'Dispensasi',
        description:
            '${dispen.name}${dispen.description != null ? ',' : ''} ${dispen.description}',
      ),
    );
  }

  final attend = day.attend;
  final shift = day.shift;
  final overtime = day.overtime;

  if (attend != null) {
    cells = [
      ...cells,
      _TimingCard(
        timeLabel: _formatTime(attend.startTime, attend.startDateTime),
        dateLabel: _formatDate(attend.startDateTime),
        description: attend.locationIn ?? 'Lokasi presensi masih kosong',
        accentColor: MColors.greenIHC.l8,
        bgColor: MColors.greenIHC.l2,
      ),
      _TimingCard(
        timeLabel: _formatTime(attend.endTime, attend.endDateTime),
        dateLabel: _formatDate(attend.endDateTime),
        description: attend.locationOut ?? 'Lokasi Presensi Masuk Kosong',
        accentColor: MColors.red.l6,
        bgColor: MColors.red.l1,
      ),
    ];
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime == null) {
    cells.add(_InfoCard(
        title: 'Istirahat',
        timeRanges: shift.startBreak == null || shift.endBreak == null
            ? 'Tidak dijadwalkan'
            : _combineTime(
                startTime: shift.startBreak,
                endTime: shift.endBreak,
              )));
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime != null) {
    cells.add(_InfoTwinCard(
      title: 'Istirahat',
      timeRanges: shift.startBreak == null || shift.endBreak == null
          ? 'Tidak dijadwalkan'
          : _combineTime(
              startTime: shift.startBreak,
              endTime: shift.endBreak,
            ),
      title2: 'Lembur',
      timeRanges2: _combineTime(
        startTime: overtime.startTime,
        endTime: overtime.endTime,
        startDateTime: overtime.startDateTime,
        endDateTime: overtime.endDateTime,
      ),
      description2: overtime.description,
    ));
  }

  return [
    Wrap(
      spacing: 12,
      runSpacing: 12,
      children: cells
          .mapIndexed(
            (i, item) => SizedBox(
              width: i > 2 || i == 0
                  ? double.infinity
                  : (MediaQuery.of(Get.context!).size.width - 44) / 2,
              child: item,
            ),
          )
          .toList(),
    ),
  ];
}

List<Widget> _buildLeaveOrHolidaySection(
  ActivityLogCalendarDay day,
  ActivityLogCalendarLegendStyle? legend,
) {
  final entry = day.leave ?? day.holiday;
  if (entry == null) {
    return const [_EmptyState(message: 'Tidak ada keterangan hari ini.')];
  }

  List<Widget> cells = [
    _InfoCard(
      timeRanges: day.leave != null
          ? (entry.name?.toLowerCase().contains('cuti') == true
              ? entry.name
              : 'Cuti ${entry.name}')
          : 'Hari Libur',
      description: day.leave != null
          ? (entry.description ?? 'Tidak ada keterangan.')
          : '${entry.name}${entry.description != null ? ',' : ''} ${entry.description}',
    ),
  ];

  final attend = day.attend;
  final shift = day.shift;
  final overtime = day.overtime;
  final dispen = day.dispen;

  if (attend != null) {
    cells = [
      ...cells,
      _TimingCard(
        timeLabel: _formatTime(attend.startTime, attend.startDateTime),
        dateLabel: _formatDate(attend.startDateTime),
        description: attend.locationIn ?? 'Lokasi presensi masih kosong',
        accentColor: MColors.greenIHC.l8,
        bgColor: MColors.greenIHC.l2,
      ),
      _TimingCard(
        timeLabel: _formatTime(attend.endTime, attend.endDateTime),
        dateLabel: _formatDate(attend.endDateTime),
        description: attend.locationOut ?? 'Lokasi Presensi Masuk Kosong',
        accentColor: MColors.red.l6,
        bgColor: MColors.red.l1,
      ),
    ];
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime == null &&
      dispen == null) {
    cells.add(_InfoCard(
        title: 'Istirahat',
        timeRanges: shift.startBreak == null || shift.endBreak == null
            ? 'Tidak dijadwalkan'
            : _combineTime(
                startTime: shift.startBreak,
                endTime: shift.endBreak,
              )));
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime != null &&
      dispen == null) {
    cells.add(_InfoTwinCard(
      title: 'Istirahat',
      timeRanges: shift.startBreak == null || shift.endBreak == null
          ? 'Tidak dijadwalkan'
          : _combineTime(
              startTime: shift.startBreak,
              endTime: shift.endBreak,
            ),
      title2: 'Lembur',
      timeRanges2: _combineTime(
        startTime: overtime.startTime,
        endTime: overtime.endTime,
        startDateTime: overtime.startDateTime,
        endDateTime: overtime.endDateTime,
      ),
      description2: overtime.description,
    ));
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime == null &&
      dispen != null) {
    cells.add(_InfoTwinCard(
      title: 'Istirahat',
      timeRanges: shift.startBreak == null || shift.endBreak == null
          ? 'Tidak dijadwalkan'
          : _combineTime(
              startTime: shift.startBreak,
              endTime: shift.endBreak,
            ),
      title2: dispen.name?.toLowerCase().contains('dispen') == true
          ? dispen.name
          : 'Dispensasi ${dispen.name}',
      timeRanges2: _combineTime(
        startTime: dispen.startTime,
        endTime: dispen.endTime,
        startDateTime: dispen.startDateTime,
        endDateTime: dispen.endDateTime,
      ),
      description2: dispen.description,
    ));
  }

  if (dispen != null && overtime != null) {
    cells.add(_InfoTwinCard(
      title: 'Lembur',
      timeRanges: _combineTime(
        startTime: overtime.startTime,
        endTime: overtime.endTime,
        startDateTime: overtime.startDateTime,
        endDateTime: overtime.endDateTime,
      ),
      description: overtime.description,
      title2: dispen.name?.toLowerCase().contains('dispen') == true
          ? dispen.name
          : 'Dispensasi ${dispen.name}',
      timeRanges2: _combineTime(
        startTime: dispen.startTime,
        endTime: dispen.endTime,
        startDateTime: dispen.startDateTime,
        endDateTime: dispen.endDateTime,
      ),
      description2: dispen.description,
    ));
  }

  return [
    Wrap(
      spacing: 12,
      runSpacing: 12,
      children: cells
          .mapIndexed(
            (i, item) => SizedBox(
              width: i > 2 || i == 0
                  ? double.infinity
                  : (MediaQuery.of(Get.context!).size.width - 44) / 2,
              child: item,
            ),
          )
          .toList(),
    ),
  ];
}

List<Widget> _buildAbsentSection(ActivityLogCalendarDay day) {
  final absent = day.absent;
  final shift = day.shift;
  final overtime = day.overtime;
  final dispen = day.dispen;

  if (absent == null) {
    return const [_EmptyState(message: 'Tidak ada data absen.')];
  }
  final List<Widget> cells = [
    _TimingCard(
      timeLabel: '--:--',
      dateLabel: _formatDate(day.date),
      description: 'Presensi Masuk Kosong',
      accentColor: MColors.greenIHC.l8,
      bgColor: MColors.greenIHC.l2,
    ),
    _TimingCard(
      timeLabel: '--:--',
      dateLabel: _formatDate(day.date),
      description: 'Presensi Keluar Kosong',
      accentColor: MColors.red.l6,
      bgColor: MColors.red.l1,
    ),
  ];

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime == null &&
      dispen == null) {
    cells.add(_InfoCard(
        title: 'Istirahat',
        timeRanges: shift.startBreak == null || shift.endBreak == null
            ? 'Tidak dijadwalkan'
            : _combineTime(
                startTime: shift.startBreak,
                endTime: shift.endBreak,
              )));
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime != null &&
      dispen == null) {
    cells.add(_InfoTwinCard(
      title: 'Istirahat',
      timeRanges: shift.startBreak == null || shift.endBreak == null
          ? 'Tidak dijadwalkan'
          : _combineTime(
              startTime: shift.startBreak,
              endTime: shift.endBreak,
            ),
      title2: 'Lembur',
      timeRanges2: _combineTime(
        startTime: overtime.startTime,
        endTime: overtime.endTime,
        startDateTime: overtime.startDateTime,
        endDateTime: overtime.endDateTime,
      ),
      description2: overtime.description,
    ));
  }

  if (shift != null &&
      shift.startBreak != null &&
      shift.endBreak != null &&
      shift.startBreak!.isNotEmpty &&
      shift.endBreak!.isNotEmpty &&
      overtime == null &&
      dispen != null) {
    cells.add(_InfoTwinCard(
      title: 'Istirahat',
      timeRanges: shift.startBreak == null || shift.endBreak == null
          ? 'Tidak dijadwalkan'
          : _combineTime(
              startTime: shift.startBreak,
              endTime: shift.endBreak,
            ),
      title2: dispen.name?.toLowerCase().contains('dispen') == true
          ? dispen.name
          : 'Dispensasi ${dispen.name}',
      timeRanges2: _combineTime(
        startTime: dispen.startTime,
        endTime: dispen.endTime,
        startDateTime: dispen.startDateTime,
        endDateTime: dispen.endDateTime,
      ),
      description2: dispen.description,
    ));
  }

  if (dispen != null && overtime != null) {
    cells.add(_InfoTwinCard(
      title: 'Lembur',
      timeRanges: _combineTime(
        startTime: overtime.startTime,
        endTime: overtime.endTime,
        startDateTime: overtime.startDateTime,
        endDateTime: overtime.endDateTime,
      ),
      description: overtime.description,
      title2: dispen.name?.toLowerCase().contains('dispen') == true
          ? dispen.name
          : 'Dispensasi ${dispen.name}',
      timeRanges2: _combineTime(
        startTime: dispen.startTime,
        endTime: dispen.endTime,
        startDateTime: dispen.startDateTime,
        endDateTime: dispen.endDateTime,
      ),
      description2: dispen.description,
    ));
  }

  return [
    Wrap(
      spacing: 12,
      runSpacing: 12,
      children: cells
          .mapIndexed(
            (i, item) => SizedBox(
              width: i > 1
                  ? double.infinity
                  : (MediaQuery.of(Get.context!).size.width - 44) / 2,
              child: item,
            ),
          )
          .toList(),
    ),
  ];
}

String _formatDate(DateTime? date) {
  if (date == null) return '-';
  return getCurrentDateWithoutDayWeek(date: date);
}

String _formatTime(String? time, DateTime? dateTime) {
  if (time != null && time.isNotEmpty) {
    return time.split(':').slice(0, 2).join(':');
  }
  if (dateTime != null) {
    return DateFormat('HH:mm').format(dateTime);
  }
  return '-';
}

String _combineTime({
  String? startTime,
  String? endTime,
  DateTime? startDateTime,
  DateTime? endDateTime,
}) {
  final start = _formatTime(startTime, startDateTime);
  final end = _formatTime(endTime, endDateTime);
  if (start == '-' && end == '-') return '-';
  if (start != '-' && end != '-') return '$start - $end';
  return start != '-' ? start : end;
}

class _StatusBanner extends StatelessWidget {
  const _StatusBanner({
    required this.foregroundColor,
    required this.label,
    required this.icon,
  });

  final Color foregroundColor;
  final String label;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: foregroundColor,
              shape: BoxShape.circle,
            ),
            child: IconifyIcon(
              icon: icon,
              size: 16,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: MText(
              text: label,
              level: MTextLevel.sm,
              color: foregroundColor,
              isBold: true,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimingCard extends StatelessWidget {
  const _TimingCard({
    this.timeLabel,
    required this.dateLabel,
    required this.description,
    required this.accentColor,
    this.bgColor,
  });

  final String? timeLabel;
  final String dateLabel;
  final String description;
  final Color accentColor;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (timeLabel != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _Chip(
                label: timeLabel!,
                color: accentColor,
                bgColor: bgColor,
              ),
            ),
          MText(
            text: dateLabel,
            level: MTextLevel.sm,
            isBold: true,
            color: MColors.grey.l8,
            align: TextAlign.center,
          ),
          const SizedBox(height: 6),
          MText(
            text: description,
            level: MTextLevel.xs,
            color: MColors.grey.l7,
            align: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    this.title,
    this.timeRanges,
    this.description,
  });

  final String? title;
  final String? timeRanges;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (title != null && title!.isNotEmpty)
            MText(
              text: title!,
              level: MTextLevel.sm,
              color: MColors.dark.l6,
              isElipsis: true,
              align: TextAlign.center,
            ),
          if (timeRanges != null) ...[
            const SizedBox(height: 12),
            _Chip(
              label: timeRanges!,
              color: MColors.dark.l4,
              bgColor: MColors.grey.l1,
            ),
          ],
          if (description != null && description!.isNotEmpty) ...[
            const SizedBox(height: 8),
            MText(
              text: description!,
              level: MTextLevel.xs,
              color: MColors.dark.l6,
              align: TextAlign.center,
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoTwinCard extends StatelessWidget {
  const _InfoTwinCard({
    this.title,
    this.timeRanges,
    this.description,
    this.title2,
    this.timeRanges2,
    this.description2,
  });

  final String? title;
  final String? title2;
  final String? timeRanges;
  final String? timeRanges2;
  final String? description;
  final String? description2;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title != null && title!.isNotEmpty)
                  MText(
                    text: title!,
                    level: MTextLevel.sm,
                    color: MColors.dark.l6,
                    isElipsis: true,
                    align: TextAlign.center,
                  ),
                if (timeRanges != null) ...[
                  const SizedBox(height: 12),
                  _Chip(
                    label: timeRanges!,
                    color: MColors.dark.l4,
                    bgColor: MColors.grey.l1,
                  ),
                ],
                if (description != null && description!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  MText(
                    text: description!,
                    level: MTextLevel.xs,
                    color: MColors.dark.l6,
                    align: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            width: 1,
            height: 64,
            color: MColors.grey.l3,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (title2 != null && title2!.isNotEmpty)
                  MText(
                    text: title2!,
                    level: MTextLevel.sm,
                    color: MColors.dark.l6,
                    isElipsis: true,
                    align: TextAlign.center,
                  ),
                if (timeRanges2 != null) ...[
                  const SizedBox(height: 12),
                  _Chip(
                    label: timeRanges2!,
                    color: MColors.dark.l4,
                    bgColor: MColors.grey.l1,
                  ),
                ],
                if (description2 != null && description2!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  MText(
                    text: description2!,
                    level: MTextLevel.xs,
                    color: MColors.dark.l6,
                    align: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: MColors.grey.l0,
        borderRadius: BorderRadius.circular(16),
      ),
      child: MText(
        text: message,
        level: MTextLevel.sm,
        color: MColors.grey.l7,
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.color, this.bgColor});

  final String label;
  final Color color;
  final Color? bgColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor ?? color.withAlpha((0.15 * 255).round()),
        borderRadius: BorderRadius.circular(12),
      ),
      child: MText(
        text: label,
        level: MTextLevel.sm,
        isBold: true,
        color: color,
        isElipsis: true,
      ),
    );
  }
}
