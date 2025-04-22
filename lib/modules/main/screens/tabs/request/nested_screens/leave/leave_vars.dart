import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify_model.dart';

enum RLeaveStatus { all, approved, pending, rejected }

class LeaveLabel {
  static String employeeId = 'Pegawai Pengganti';
  static String employeeCode = 'ID Karyawan';
  static String employeeName = 'Nama Karyawan';
  static String divisionName = 'Divisi / Fungsi';
  static String subDivisionName = 'Sub-Divisi / Sub-Fungsi';

  static String leaveId = "Jenis Cuti";
  static String date = "Tanggal";
  static String startDate = 'Tanggal Awal';
  static String endDate = 'Tanggal Akhir';
  static String endHour = "Jam Akhir";
  static String countDate = "Lama Hari Cuti";
  static String startHour = "Jam Mulai";
  static String description = "Deskripsi";
  static String fileId = "File Pendukung";

  static String countHour = 'Lama Jam Cuti';

  static String checkinTime = "Jam Masuk Baru";
  static String checkoutTime = "Jam Keluar Baru";
  static String entryDate = "Tanggal Masuk";
  static String exitDate = "Tanggal Keluar";
  static String type = "Jenis";
  static String status = "Status";
}

enum LeaveTabEnum { approver, requester }

class LeaveVars {
  static int rowLimit = 10;

  static String title = 'Cuti';
  static String createTitle = 'Tambah Cuti';
  static String editTitle = 'Edit Cuti';
  static String titleForm1 = 'Data Karyawan';

  // form name
  static String employeeId = 'responsibleEmployeeId';
  static String employeeCode = 'pegawaiNomor';
  static String employeeName = 'pegawaiNama';
  static String divisionName = 'divisionName';
  static String subDivisionName = 'subDivisionName';
  static String fileId = 'fileId';

  static String date = 'requestDate';
  static String startDate = 'startDate';
  static String endDate = 'endDate';
  static String countDate = 'countDate';
  static String description = 'description';
  static String leaveId = 'leaveId';

  static String endHour = 'endHour';
  static String startHour = 'startHour';
  static String countHour = 'countHour';

  static String checkinTime = "checkinTime";
  static String checkoutTime = "checkoutTime";
  static String entryDate = "entryDate";
  static String exitDate = "exitDate";
  static String type = "type";
  static String status = "status";
  static String comment = "comment";
  static String leaveApprovalId = 'leaveApprovalId';

  static String cancellationReason = 'cancellationReason';


  static Map<RLeaveStatus, Map<String, dynamic>> getStatusQuery = {
    RLeaveStatus.all: {},
    RLeaveStatus.approved: {},
    RLeaveStatus.pending: {},
    RLeaveStatus.rejected: {},
  };

  static List<TabWithIconifyModel> tabs = [
    TabWithIconifyModel(
      label: 'Pengajuan',
      value: LeaveTabEnum.requester.toString(),
      iconifyKey: 'tabler:list',
    ),
    TabWithIconifyModel(
      label: 'Persetujuan',
      value: LeaveTabEnum.approver.toString(),
      iconifyKey: 'tabler:check',
    ),
  ];
}
