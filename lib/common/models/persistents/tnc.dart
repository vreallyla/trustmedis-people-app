class TnCModel {
  DateTime? approvedDate;
  String? version;

  TnCModel({this.approvedDate, this.version});

  TnCModel.fromJson(Map<String, dynamic> json) {
    approvedDate = json['approved_date'] != null
        ? DateTime.parse(json['approved_date'])
        : null;
    version = json['version'];
  }

  Map<String, dynamic> toJson() {
    return {
      'approved_date': approvedDate?.toIso8601String(),
      'version': version,
    };
  }
}
