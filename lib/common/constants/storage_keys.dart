abstract class StorageKeys {
  static String firstLaunched =
      'first-launched'; // bool -> open onboarding screen flag
  static String deviceId = 'device-id'; // String -> set on first launched
  static String fcmToken = 'fcm-token'; // String
  static String credentialJWT = 'credentials'; // String
  static String branchCode = 'branch-code'; // String
  static String lastFetched = 'last-fetched'; // DateTime
  static String lastReqJwt = 'last-req-jwt'; // DateTime

  static String tncData = 'tnc_data'; // tnc

}
