import 'package:flutter/foundation.dart';

abstract class Config {
  static bool isDev = kDebugMode;

  static bool loginWithOtp = false;

  @Deprecated('changes config in .env file')
  static const String graphql = kDebugMode
      ? 'https://trustmedis-people-backend.dev.his-next.id/graphql'
      : 'https://trustmedis-people-backend.dev.his-next.id/graphql';
  // ? 'https://m-api-hcm.nmu.co.id/graphql'
  // : 'https://m-api-hcm.nmu.co.id/graphql'
  @Deprecated('changes config in .env file')
  static const String wsGql = kDebugMode
      ? 'wss://trustmedis-people-backend.dev.his-next.id/graphql'
      : 'wss://trustmedis-people-backend.dev.his-next.id/graphql';
  // ? 'wss://m-api-hcm.nmu.co.id/graphql'
  // : 'wss://m-api-hcm.nmu.co.id/graphql'
}
