class LeaveReqListModel {
  final DateTime reqDate;
  final String reqStatus;
  final String reqId;
  final String? leaveType;

  const LeaveReqListModel({
    required this.reqId,
    required this.reqDate,
    required this.reqStatus,
    this.leaveType,
  });
}
