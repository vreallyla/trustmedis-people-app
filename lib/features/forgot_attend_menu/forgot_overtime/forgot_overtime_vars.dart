import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify_model.dart';

enum RForgotOvertimeStatus { all, approved, pending, rejected }

class ForgotOvertimeLabel {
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

enum ForgotOvertimeTabEnum { approver, requester }

class ForgotOvertimeVars {
  static int rowLimit = 10;

  static String title = 'Update Absensi Lembur';
    static String createTitle = 'Tambah Update Absensi Lembur';
  static String editTitle = 'Edit Update Absensi Lembur';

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


  static Map<RForgotOvertimeStatus, Map<String, dynamic>> getStatusQuery = {
    RForgotOvertimeStatus.all: {},
    RForgotOvertimeStatus.approved: {},
    RForgotOvertimeStatus.pending: {},
    RForgotOvertimeStatus.rejected: {},
  };

  static List<TabWithIconifyModel> tabs = [
    TabWithIconifyModel(
      label: 'Pengajuan',
      value: ForgotOvertimeTabEnum.requester.toString(),
      iconifyKey: 'tabler:list',
    ),
    TabWithIconifyModel(
      label: 'Persetujuan',
      value: ForgotOvertimeTabEnum.approver.toString(),
      iconifyKey: 'tabler:check',
    ),
  ];
}
