class ForgotOvertimeNewModel {
  DateTime date;
  String endHour;
  int forgotOvertimeId;
  String startHour;
  String? description;
  String? target;

  ForgotOvertimeNewModel({
    required this.date,
    required this.description,
    required this.endHour,
    required this.forgotOvertimeId,
    required this.startHour,
    required this.target,
  });
}
