import 'package:trustmedis_careezy/common/widgets/tabs/tab_with_iconify_model.dart';

enum RDispensationStatus { all, approved, pending, rejected }

class DispensationLabel {
  static String employeeCode = 'ID Karyawan';
  static String employeeName = 'Nama Karyawan';
  static String divisionName = 'Divisi / Fungsi';
  static String subDivisionName = 'Sub-Divisi / Sub-Fungsi';

  static String dispensationId = "Jenis";
  static String startDate = "Awal Tanggal";
  static String endDate = "Akhir Tanggal";
  static String date = "Tanggal";
  static String endHour = "Jam Akhir";
  static String startHour = "Jam Mulai";
  static String description = "Deskripsi";
  static String countHour = 'Lama Dispensasi';

  static String checkinTime = "Jam Masuk Baru";
  static String checkoutTime = "Jam Keluar Baru";
  static String entryDate = "Tanggal Masuk";
  static String exitDate = "Tanggal Keluar";
  static String type = "Jenis";
  static String status = "Status";
}

enum DispensationTabEnum { approver, requester }

class DispensationVars {
  static int rowLimit = 10;

  static String title = 'Dispensasi';
  static String titleForm1 = 'Data Karyawan';
  static String editTitle = 'Edit Dispensasi';

  static String cancellationReason = 'cancellationReason';


  // form name
  static String employeeCode = 'pegawaiNomor';
  static String employeeName = 'pegawaiNama';
  static String divisionName = 'divisionName';
  static String subDivisionName = 'subDivisionName';

  static String date = 'date';
  static String startDate = 'startDate';
  static String endDate = 'endDate';
  static String description = 'description';
  static String dispensationId = 'dispensationId';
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

  static Map<RDispensationStatus, Map<String, dynamic>> getStatusQuery = {
    RDispensationStatus.all: {},
    RDispensationStatus.approved: {},
    RDispensationStatus.pending: {},
    RDispensationStatus.rejected: {},
  };

  static List<TabWithIconifyModel> tabs = [
    TabWithIconifyModel(
      label: 'Pengajuan',
      value: DispensationTabEnum.requester.toString(),
      iconifyKey: 'tabler:list',
    ),
    TabWithIconifyModel(
      label: 'Persetujuan',
      value: DispensationTabEnum.approver.toString(),
      iconifyKey: 'tabler:check',
    ),
  ];
}
