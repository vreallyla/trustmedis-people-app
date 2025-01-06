abstract class GetKeys {
  static const String keyNoOpen = 'no_open_message';
  static const String keyUnuthorization = 'authroization_message';
  static const String keyServerTimeout = 'server_timeout_message';

  static bool checkError(dynamic e) {
    return e is Map &&
        e.containsKey('message') &&
        [keyNoOpen, keyUnuthorization, keyServerTimeout].contains(e['message']);
  }
}
