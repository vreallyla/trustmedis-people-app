class ShiftSwitchReqListModel {
  final DateTime reqDate;
  final String reqStatus;
  final String reqId;
  final String? employeeName;
  final String? employeePhoto;

  const ShiftSwitchReqListModel({
    required this.reqId,
    required this.reqDate,
    required this.reqStatus,
    this.employeeName,
    this.employeePhoto,
  });
}
