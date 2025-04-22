import 'package:trustmedis_careezy/common/widgets/forms/combobox/models/combobox_model.dart';
import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify_model.dart';

enum ROvertimeStatus { all, approved, pending, rejected }

class OvertimeLabel {
  static String employeeCode = 'ID Karyawan';
  static String employeeName = 'Nama Karyawan';
  static String divisionName = 'Divisi / Fungsi';
  static String subDivisionName = 'Sub-Divisi / Sub-Fungsi';

  static String overtimeId = 'Jenis';
  static String location = 'Lokasi';
  static String date = 'Tanggal';
  static String minuteTotal = 'Total Jam';
  static String description = 'Deskripsi';
  static String startHour = 'Jam Mulai';
  static String endHour = 'Jam Akhir';
  static String target = 'Target Lembur';
  static String status = 'Status';
  static String totalHours = 'Total Jam';
}

enum OverTimeRoleEnum { approver, requester }

enum LocationTypeEnum { onPremise, anywhere }

class OvertimeVars {
  static int rowLimit = 10;

  static String title = 'Lembur';
  static String createTitle = 'Tambah Lembur';
  static String editTitle = 'Edit Lembur';

  // form name
  static String employeeCode = 'pegawaiNomor';
  static String employeeName = 'pegawaiNama';
  static String divisionName = 'divisionName';
  static String subDivisionName = 'subDivisionName';

  static String location = 'checkRadius';
  static String dateStart = 'startDate';
  static String dateEnd = 'endDate';
  static String minuteTotal = 'totalMinute';
  static String description = 'description';
  static String endHour = 'endHour';
  static String overtimeId = 'overtimeId';
  static String startHour = 'startHour';
  static String target = 'target';
  static String status = 'status';
  static String checkin = 'checkin';
  static String checkout = 'checkout';
  static String totalHours = 'totalHourst';

  static String cancellationReason = 'cancellationReason';

  static List<ComboBoxModel> locationOpts = [
    ComboBoxModel(
      value: LocationTypeEnum.onPremise.toString(),
      label: 'Di Area Unit Kerja',
    ),
    ComboBoxModel(
      value: LocationTypeEnum.anywhere.toString(),
      label: 'Di Luar Area Unit Kerja',
    ),
  ];

  bool locationParseToPayload(String value) =>
      locationOpts.firstWhere((element) => element.value == value).value ==
      LocationTypeEnum.onPremise.toString();

  String locationParseToLabel(bool value) => locationOpts
      .firstWhere((element) =>
          element.value ==
          (value
              ? LocationTypeEnum.onPremise.toString()
              : LocationTypeEnum.anywhere.toString()))
      .label;

  static Map<ROvertimeStatus, Map<String, dynamic>> getStatusQuery = {
    ROvertimeStatus.all: {},
    ROvertimeStatus.approved: {},
    ROvertimeStatus.pending: {},
    ROvertimeStatus.rejected: {},
  };

  static List<TabWithIconifyModel> tabs = [
    TabWithIconifyModel(
      label: 'Pengajuan',
      value: OverTimeRoleEnum.requester.toString(),
      iconifyKey: 'tabler:list',
    ),
    TabWithIconifyModel(
      label: 'Persetujuan',
      value: OverTimeRoleEnum.approver.toString(),
      iconifyKey: 'tabler:check',
    ),
  ];
}
