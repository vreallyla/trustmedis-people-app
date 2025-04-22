class OvertimeEditModel {
  DateTime date;
  String endHour;
  int overtimeId;
  String startHour;
  String? description;
  String? target;

  OvertimeEditModel({
    required this.date,
    required this.description,
    required this.endHour,
    required this.overtimeId,
    required this.startHour,
    required this.target,
  });
}
