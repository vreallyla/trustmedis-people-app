class AttendModel {
  double? lat;
  double? long;
  String? title;
  List<AttendDetailModel> details;

  AttendModel({
    this.lat,
    this.long,
    this.title,
    this.details = const [],
  });

  AttendModel copyWith({
    double? lat,
    double? long,
    String? title,
    List<AttendDetailModel>? details,
  }) {
    return AttendModel(
      lat: lat ?? this.lat,
      long: long ?? this.long,
      title: title ?? this.title,
      details: details ?? this.details,
    );
  }

  factory AttendModel.fromJson(Map<String, dynamic> json) {
    return AttendModel(
      lat: json['lat'],
      long: json['long'],
      title: json['title'],
      details: json['detail'],
    );
  }
}

class AttendDetailModel {
  num radiusDistances;
  String unitRadius;

  AttendDetailModel({
    required this.radiusDistances,
    required this.unitRadius,
  });

  factory AttendDetailModel.fromJson(Map<String, dynamic> json) {
    return AttendDetailModel(
      radiusDistances: json['radiusDistances'],
      unitRadius: json['unitRadius'],
    );
  }
}
