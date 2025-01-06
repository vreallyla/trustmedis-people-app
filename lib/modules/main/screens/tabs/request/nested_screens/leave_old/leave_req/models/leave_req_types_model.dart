class LeaveReqTypeModel {
  final String id;
  final String name;
  final int balance;

  const LeaveReqTypeModel({
    required this.id,
    required this.name,
    required this.balance,
  });

  static List<LeaveReqTypeModel> parseFromMap({
    required List<Map<String, dynamic>> data,
  }) {
    List<LeaveReqTypeModel> resp = [];

    for (final dt in data) {
      resp.add(LeaveReqTypeModel(
        id: dt['id'] is String ? dt['id'] : '',
        name: dt['name'] is String ? dt['name'] : '',
        balance: dt['balance'] is int ? dt['balance'] : 0,
      ));
    }

    return resp;
  }
}
