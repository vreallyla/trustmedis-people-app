import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/activity_log_model.dart';
import 'package:trustmedis_careezy/modules/main/screens/tabs/request/activity_log/controller/activity_log_controller.dart';
import 'package:trustmedis_careezy/styles/m_colors.dart';

class ActivityLogVars {
  static String title = 'Laporan Kehadiran';

  static final Map<ActivityLogAttendanceStatus, ActivityLogCalendarLegendStyle>
      legendStyles = {
    ActivityLogAttendanceStatus.hadir: ActivityLogCalendarLegendStyle(
      label: 'Hadir',
      message: 'Status Kehadiran Hadir',
      icon: 'tabler:check',
      indicatorColor: MColors.greenIHC.l8,
      backgroundColor: MColors.greenIHC.l2,
    ),
    ActivityLogAttendanceStatus.absen: ActivityLogCalendarLegendStyle(
      label: 'Absen',
      message: 'Status Kehadiran Absen',
      icon: 'tabler:x',
      indicatorColor: MColors.grey.l6,
      backgroundColor: MColors.grey.l1,
    ),
    ActivityLogAttendanceStatus.dispensasi: ActivityLogCalendarLegendStyle(
      label: 'Dispensasi',
      message: 'Status Kehadiran Dispensasi',
      icon: 'tabler:clock-hour-9',
      indicatorColor: MColors.yellow.l8,
      backgroundColor: MColors.yellow.l1,
    ),
    ActivityLogAttendanceStatus.liburCuti: ActivityLogCalendarLegendStyle(
      label: 'Libur / Cuti',
      message: 'Status Hari Libur',
      icon: 'tabler:beach',
      indicatorColor: MColors.red.l8,
      backgroundColor: MColors.red.l0,
    ),
  };
}
