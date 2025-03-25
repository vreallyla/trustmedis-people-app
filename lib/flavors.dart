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
        return 'Careezy [Dev]';
      case Flavor.staging:
        return 'Careezy [Staging]';
      case Flavor.production:
        return 'Careezy by Trusmedis';
    }
  }
    static String get envFilename => switch (appFlavor) {
        Flavor.development => '.env.dev',
        Flavor.staging => '.env.staging',
        Flavor.production => '.env.production',
      };

  static String get packageName => switch (appFlavor) {
        Flavor.development => 'com.nmu.simfonia_hcis.dev',
        Flavor.staging => 'com.nmu.simfonia_hcis.staging',
        Flavor.production => 'com.nmu.simfonia_hcis',
      };

}
