class ForgotAttendEditModel {
  DateTime date;
  String endHour;
  int forgotAttendId;
  String startHour;
  String? description;
  String? target;

  ForgotAttendEditModel({
    required this.date,
    required this.description,
    required this.endHour,
    required this.forgotAttendId,
    required this.startHour,
    required this.target,
  });
}
