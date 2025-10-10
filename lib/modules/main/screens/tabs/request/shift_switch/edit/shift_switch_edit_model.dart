class ShiftSwitchEditModel {
  DateTime date;
  String endHour;
  int shiftSwitchId;
  String startHour;
  String? description;
  String? target;

  ShiftSwitchEditModel({
    required this.date,
    required this.description,
    required this.endHour,
    required this.shiftSwitchId,
    required this.startHour,
    required this.target,
  });
}
