class ShiftSwitchAcceptListModel {
  final DateTime receiveDate;
  final String shiftId;
  final String receiveId;
  final String? employeeName;
  final String? employeePhoto;

  const ShiftSwitchAcceptListModel({
    required this.shiftId,
    required this.receiveId,
    required this.receiveDate,
    this.employeeName,
    this.employeePhoto,
  });
}
