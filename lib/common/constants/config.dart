import 'package:flutter/foundation.dart';

abstract class Config {
  static bool isDev = kDebugMode;

  static bool loginWithOtp = false;

  static const String graphql = kDebugMode
      ? 'https://hcm-dev.trustmedis.net/be-api-new/graphql'
      : 'https://hcm-dev.trustmedis.net/be-api-new/graphql';
  // ? 'https://m-api-hcm.nmu.co.id/graphql'
  // : 'https://m-api-hcm.nmu.co.id/graphql'
  static const String wsGql = kDebugMode
      ? 'wss://hcm-dev.trustmedis.net/be-api-new/graphql'
      : 'wss://hcm-dev.trustmedis.net/be-api-new/graphql';
  // ? 'wss://m-api-hcm.nmu.co.id/graphql'
  // : 'wss://m-api-hcm.nmu.co.id/graphql'
}
