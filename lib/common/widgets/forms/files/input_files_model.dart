class InputFilesModel {
  final String url;
  final String value;
  final String label;

  static List<InputFilesModel> parseFromMap({
    required String urlKey,
    required String labelKey,
    required String valueKey,
    required List data,
  }) =>
      data
          .map((dt) => InputFilesModel(
                label: dt[labelKey] is String ? dt[labelKey] : '',
                value: dt[valueKey] is String ? dt[valueKey] : '',
                url: dt[urlKey] is String ? dt[urlKey] : '',
              ))
          .toList();

  InputFilesModel({
    required this.url,
    required this.value,
    required this.label,
  });

  Map get toMap => {
        'value': value,
        'label': label,
        'url': url,
      };
}
