class CardTransFilterValue {
  DateTime? monthYear;
  String? category;

  CardTransFilterValue({this.monthYear, this.category});

  CardTransFilterValue.fromJson(Map<String, dynamic> json) {
    monthYear = json['monthYear'];
    category = json['category'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['monthYear'] = monthYear;
    data['category'] = category;
    return data;
  }
}

class CardTransFilterCategory {
  String label;
  String value;

  CardTransFilterCategory({required this.label, required this.value});

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['label'] = label;
    data['value'] = value;
    return data;
  }
}
