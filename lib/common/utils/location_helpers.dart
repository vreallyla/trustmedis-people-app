import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/models/location_model.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:geocoding/geocoding.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

/// Determine the current position of the device.
///
/// When the location services are not enabled or permissions
/// are denied the `Future` will return an error.

class LocationHelpers {
  final loadingC = Get.find<LoadingController>();
  final dialog = Get.find<DialogMessageConttroler>();

  Future<LocationModel> determinePosition({bool withLoading = true}) async {
    bool serviceEnabled;
    PermissionStatus permission;

// open loading global
    if (withLoading) loadingC.globalTrue();

    String? error;

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      // Location services are not enabled don't continue
      // accessing the position and request users of the
      // App to enable the location services.
      error = ('Lokasi GPS mati. harap nyalakan GPS');
    }

    // Check permission status
    permission = await Permission.locationWhenInUse.status;

    if (permission.isDenied) {
      // Request permission
      permission = await Permission.locationWhenInUse.request();

      if (permission.isDenied) {
        // Permissions are denied, next time you could try
        // requesting permissions again (this is also where
        // Android's shouldShowRequestPermissionRationale
        // returned true. According to Android guidelines
        // your App should show an explanatory UI now.
        error = ('Untuk masuk harap beri akses lokasi');
      }
    }

    if (permission.isPermanentlyDenied) {
      // Permissions are denied forever, handle appropriately.
      error =
          ('Akses Lokasi tidak bisa diakses secara permanent, buka pengaturan aplikasi untuk memberikan akses lokasi.');
    }

    if (error != null) {
      if (withLoading) loadingC.globalFalse();

      await Future.delayed(const Duration(milliseconds: 200));

      dialog.add(DialogMessageModel(
          message: error.toString(), typeMsg: DialogMessageType.error));

      Logger().error(error);
      return Future.error(error);
    } else {
      // When we reach here, permissions are granted and we can
      // continue accessing the position of the device.
      final response = await Geolocator.getCurrentPosition();

      final details = await _getAddressFromLatLng(response);

      loadingC.globalFalse();

      return LocationModel(response, details, response.isMocked);
    }
  }

  Future<LocationDetailModel> _getAddressFromLatLng(Position loc) async {
    try {
      List<Placemark> placemarks =
          await placemarkFromCoordinates(loc.latitude, loc.longitude);

      final place = placemarks[0];

      final response = {
        'title':
            '${place.street}, ${place.subLocality}, ${place.locality}, ${place.subAdministrativeArea}, ${place.administrativeArea}, ${place.postalCode}, ${place.country}',
        'detail': 'Akurasi Lokasi = <50m',
      };

      Logger().info({'desc': 'location info', 'data': response});

      return LocationDetailModel(response['title']!, response['detail']!);
    } catch (e, i) {
      await Sentry.configureScope((scope) {
        scope.setContexts("map_info", {
          'lat': loc.latitude,
          'long': loc.longitude,
          'accuracy': loc.accuracy,
          'altitude': loc.altitude,
          'speed': loc.speed,
          'speedAccuracy': loc.speedAccuracy,
          'heading': loc.heading,
        }); // Reset contexts
      });

      await Sentry.captureException(
        e,
        stackTrace: i,
      );

      await Sentry.configureScope((scope) {
        scope.setContexts("map_info", null); // Reset contexts
      });

      return LocationDetailModel(
          'Tidak dapat memuat informasi lokasi anda', 'Akurasi Lokasi = <50m');
    }
  }
}
