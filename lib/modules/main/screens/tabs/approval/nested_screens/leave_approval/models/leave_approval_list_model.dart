class LeaveApprovalListModel {
  final DateTime receiveDate;
  final String leaveId;
  final String typeName;
  final String receiveId;
  final int calcDays;
  final String? employeeName;

  const LeaveApprovalListModel({
    required this.leaveId,
    required this.receiveId,
    required this.typeName,
    required this.receiveDate,
    this.employeeName,
    this.calcDays = 0,
  });
}
