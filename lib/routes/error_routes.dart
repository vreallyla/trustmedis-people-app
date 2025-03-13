import 'package:get/get.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';
import 'package:trustmedis_careezy/modules/errors/error_coming_soon.dart';
import 'package:trustmedis_careezy/modules/errors/error_mantainance.dart';
import 'package:trustmedis_careezy/modules/errors/error_no_internet.dart';
import 'package:trustmedis_careezy/modules/errors/error_not_found.dart';
import 'package:trustmedis_careezy/modules/errors/error_server_no_reached.dart';

class ErrorRoutes {
  final RouteKeys keys = RouteKeys();

  List<GetPage> init() => [
        GetPage(
          name: keys.errorNoInternet,
          page: () => const ErrorNoInternet(),
        ),
        GetPage(
          name: keys.errorServerNoReacted,
          page: () => const ErrorServerNoReached(),
        ),
        GetPage(
          name: keys.errorMaintainance,
          page: () => const ErrorMaintainance(),
        ),
        GetPage(
          name: keys.errorComingSoon,
          page: () => const ErrorComingSoon(),
        ),
        GetPage(
          name: keys.errorNotFound,
          page: () => const ErrorNotFound(),
        ),
      ];
}
