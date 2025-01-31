import 'package:get/get.dart';

class ValidateController extends GetxController {
  final RxMap<String, Map<String, List<String>>> validates =
      <String, Map<String, List<String>>>{}.obs;

  Map<String, List<String>> getValidate(String key) {
    return hasData(key) ? validates[key] ?? {} : {};
  }

  bool hasData(String key) {
    return validates.containsKey(key);
  }

  void setValidate(String key, Map<String, List<String>> data) {
    validates.value = {...validates, key: data};
  }

  void removeValidate(String key) {
    if (!hasData(key)) return;
    validates.removeWhere((e, _) => e.toString() == key);
  }

  void removeInnerKey(String key, String innerKey) {
    if (!validates.containsKey(key)) return;

    final innerMap = validates[key];
    if (innerMap != null && innerMap.containsKey(innerKey)) {
      innerMap.remove(innerKey);
      validates[key] = innerMap;
    }
  }
}
