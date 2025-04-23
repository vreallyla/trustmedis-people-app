import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify_model.dart';

enum RForgotAttendStatus { all, approved, pending, rejected }

class ForgotAttendLabel {
  static String employeeCode = 'ID Karyawan';
  static String employeeName = 'Nama Karyawan';
  static String divisionName = 'Divisi / Fungsi';
  static String subDivisionName = 'Sub-Divisi / Sub-Fungsi';

  static String checkinTime = "Jam Masuk Baru";
  static String checkoutTime = "Jam Keluar Baru";
  static String description = "Deskripsi";
  static String entryDate = "Tanggal Masuk";
  static String exitDate = "Tanggal Keluar";
  static String type = "Jenis";
  static String status = "Status";
}

enum ForgotAttendTabEnum { approver, requester }

class ForgotAttendVars {
  static int rowLimit = 10;

  static String title = 'Lupa Absensi';
  static String createTitle = 'Tambah Lupa Absensi';
  static String editTitle = 'Edit Lupa Absensi';

  // form name
  static String employeeCode = 'pegawaiNomor';
  static String employeeName = 'pegawaiNama';
  static String divisionName = 'divisionName';
  static String subDivisionName = 'subDivisionName';

  static String checkinTime = "checkinTime";
  static String checkoutTime = "checkoutTime";
  static String description = "description";
  static String entryDate = "entryDate";
  static String exitDate = "exitDate";
  static String type = "type";
  static String status = "status";
  static String comment = "comment";

  static String cancellationReason = 'cancellationReason';


  static Map<RForgotAttendStatus, Map<String, dynamic>> getStatusQuery = {
    RForgotAttendStatus.all: {},
    RForgotAttendStatus.approved: {},
    RForgotAttendStatus.pending: {},
    RForgotAttendStatus.rejected: {},
  };

  static List<TabWithIconifyModel> tabs = [
    TabWithIconifyModel(
      label: 'Pengajuan',
      value: ForgotAttendTabEnum.requester.toString(),
      iconifyKey: 'tabler:list',
    ),
    TabWithIconifyModel(
      label: 'Persetujuan',
      value: ForgotAttendTabEnum.approver.toString(),
      iconifyKey: 'tabler:check',
    ),
  ];
}
