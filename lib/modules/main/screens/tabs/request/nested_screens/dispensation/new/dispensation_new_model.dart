class DispensationNewModel {
  DateTime date;
  String endHour;
  int dispensationId;
  String startHour;
  String? description;
  String? target;

  DispensationNewModel({
    required this.date,
    required this.description,
    required this.endHour,
    required this.dispensationId,
    required this.startHour,
    required this.target,
  });
}
