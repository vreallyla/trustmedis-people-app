import 'package:get_storage/get_storage.dart';

// todo:: encrypt data when isn't dev mode
class StoragePersistentHelpers {
  final box = GetStorage();

  void setData(String key, dynamic data) {
    box.write(key, data);
  }

  dynamic getData(String key) {
    return box.read(key);
  }

  void removeData(String key) {
    if (getData(key) != null) {
      box.remove(key);
    }
  }

  void resetData(String key) {
    if (getData(key) != null) {
      box.remove(key);
    }
  }
}
