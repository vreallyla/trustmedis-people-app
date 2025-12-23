import 'dart:io';

enum Flavor {
  development,
  staging,
  production,
}

class F {
  static late final Flavor appFlavor;

  static String get name => appFlavor.name;

  static String get title {
    switch (appFlavor) {
      case Flavor.development:
        return 'Cirql [Dev]';
      case Flavor.staging:
        return 'Cirql [Staging]';
      case Flavor.production:
        return 'Cirql by Trustmedis';
    }
  }

  static String get envFilename => switch (appFlavor) {
        Flavor.development => '.env.dev',
        Flavor.staging => '.env.staging',
        Flavor.production => '.env.production',
      };

  static String get iOSId => switch (appFlavor) {
          Flavor.development => '6756601357',
          Flavor.staging => '6756601392',
          Flavor.production => '6756601392',
        }
     ;
     
  static String get packageName => Platform.isIOS
      ? switch (appFlavor) {
          Flavor.development => 'com.trustmedis.cirql.dev',
          Flavor.staging => 'com.trustmedis.cirql.staging',
          Flavor.production => 'com.trustmedis.cirql',
        }
      : switch (appFlavor) {
          Flavor.development => 'com.nmu.simfonia_hcis.dev',
          Flavor.staging => 'com.nmu.simfonia_hcis.staging',
          Flavor.production => 'com.nmu.simfonia_hcis',
        };
}
