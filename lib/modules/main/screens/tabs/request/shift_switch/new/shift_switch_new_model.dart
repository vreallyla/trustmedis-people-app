class ShiftSwitchNewModel {
  DateTime date;
  String endHour;
  int shiftSwitchId;
  String startHour;
  String? description;
  String? target;

  ShiftSwitchNewModel({
    required this.date,
    required this.description,
    required this.endHour,
    required this.shiftSwitchId,
    required this.startHour,
    required this.target,
  });
}
