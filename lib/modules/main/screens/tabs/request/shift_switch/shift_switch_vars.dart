import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify_model.dart';

enum RShiftSwitchStatus { all, approved, pending, rejected }

class ShiftSwitchLabel {
  static String employeeCode = 'ID Karyawan';
  static String employeeName = 'Nama Karyawan';
  static String divisionName = 'Divisi / Fungsi';
  static String subDivisionName = 'Sub-Divisi / Sub-Fungsi';

  static String alasanTukar = 'Keterangan';
  static String pegawaiId = 'Pegawai Pengaju';
  static String pegawaiIdKepada = 'Pegawai yang Ditukar';
  static String shiftIdAkhir = 'Shift';
  static String shiftIdAwal = 'Shift';
  static String tanggalTukar = 'Tanggal Tukar Shift';

  static String description = "Deskripsi";
  static String status = "Status";
}

enum ShiftSwitchTabEnum { approver, requester }

class ShiftSwitchVars {
  static int rowLimit = 10;

  static String title = 'Tukar Shift';
  static String createTitle = 'Tambah Tukar Shift';
  static String editTitle = 'Edit Tukar Shift';
  static String titleForm1 = 'Data Karyawan';

  // form name
  static String employeeCode = 'pegawaiNomor';
  static String employeeName = 'pegawaiNama';
  static String divisionName = 'divisionName';
  static String subDivisionName = 'subDivisionName';

  static String alasanTukar = 'alasanTukar';
  static String pegawaiId = 'pegawaiId';
  static String pegawaiIdKepada = 'pegawaiIdKepada';
  static String shiftIdAkhir = 'shiftIdAkhir';
  static String shiftIdAwal = 'shiftIdAwal';
  static String tanggalTukar = 'tanggalTukar';

  static String status = "status";
  static String comment = "comment";

  static String cancellationReason = 'cancellationReason';

  static Map<RShiftSwitchStatus, Map<String, dynamic>> getStatusQuery = {
    RShiftSwitchStatus.all: {},
    RShiftSwitchStatus.approved: {},
    RShiftSwitchStatus.pending: {},
    RShiftSwitchStatus.rejected: {},
  };

  static List<TabWithIconifyModel> tabs = [
    TabWithIconifyModel(
      label: 'Pengajuan',
      value: ShiftSwitchTabEnum.requester.toString(),
      iconifyKey: 'tabler:list',
    ),
    TabWithIconifyModel(
      label: 'Persetujuan',
      value: ShiftSwitchTabEnum.approver.toString(),
      iconifyKey: 'tabler:check',
    ),
  ];
}
