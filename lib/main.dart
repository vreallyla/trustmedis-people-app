import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:graphql/client.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:salesiq_mobilisten/salesiq_mobilisten.dart';
// TODO: ENABLE WHEN USING IOS ZOHO SALESIQ SDK
// import 'package:salesiq_mobilisten/salesiq_mobilisten.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/utils/fcm_helpers.dart';
import 'package:trustmedis_careezy/firebase_options_dev.dart';
import 'package:trustmedis_careezy/firebase_options_prod.dart';
import 'package:trustmedis_careezy/firebase_options_staging.dart';
import 'package:trustmedis_careezy/flavors.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:trustmedis_careezy/common/constants/keys.dart';

import 'app.dart';

FutureOr<void> main() async {
  // handdle issue notifications
  WidgetsFlutterBinding.ensureInitialized();

  // Aktifkan edge-to-edge layout
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  // Set warna dan ikon system bar
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // init env
  await dotenv.load(fileName: F.envFilename);
  print('Loaded env: ${F.envFilename}');
  print('Loaded env: $appFlavor');

  final info = await PackageInfo.fromPlatform();

  // iOS: info.packageName == CFBundleIdentifier
  // Android: info.packageName == applicationId
  print('App name: ${info.appName}');
  print('Package/BUNDLE ID: ${info.packageName}');
  print('Version: ${info.version} (${info.buildNumber})');

  // init: localstorage
  await GetStorage.init();

  try{

  // SalesIQ Mobilisten init
  if (dotenv.env['ZOHO_SALESIQ_APP_KEY'] != null &&
      dotenv.env['ZOHO_SALESIQ_ACCESS_KEY'] != null) {
    final SalesIQConfiguration configuration = SalesIQConfiguration(
      appKey: dotenv.env['ZOHO_SALESIQ_APP_KEY']!,
      accessKey: dotenv.env['ZOHO_SALESIQ_ACCESS_KEY']!,
    );
    await ZohoSalesIQ.initialize(configuration);
    ZohoSalesIQ.launcher.show(VisibilityMode.never);
  }
  }catch(e){
    print('SalesIQ init error: ${dotenv.env['ZOHO_SALESIQ_APP_KEY']}');
    print('SalesIQ init error: $e');
  }


  // Inisialisasi data zona waktu
  tz.initializeTimeZones();

  // init: device id at first launched
  StorageController().setDeviceId();

  // init fcm
  if (Firebase.apps.isEmpty) {
    await Firebase.initializeApp(
      name: 'app_${F.appFlavor.name}',
      options: F.appFlavor == Flavor.production
          ? DefaultFirebaseDevOptions.currentPlatform
          : F.appFlavor == Flavor.staging
              ? DefaultFirebaseStagingOptions.currentPlatform
              : DefaultFirebaseProdOptions.currentPlatform,
    );
  }
  await FcmHelpers().initToken();
  FcmHelpers().onInit();

  await SentryFlutter.init(
    (options) {
      options.dsn = dotenv.env['SENTRY_DSN'];
      // Set tracesSampleRate to 1.0 to capture 100% of transactions for tracing.
      // We recommend adjusting this value in production.
      options.tracesSampleRate = 0.1;
      // The sampling rate for profiling is relative to tracesSampleRate
      // Setting to 1.0 will profile 100% of sampled transactions:
      options.profilesSampleRate = 0.1;
    },
    appRunner: () {
      // Initialize the locale data
      initializeDateFormatting('id_ID', null).then((_) {
        runApp(const App());
      });
    },
  );

  await SentryFlutter.init(
    (options) {
      options.dsn = dotenv.env['SENTRY_DSN'];

      options.environment =
          F.appFlavor == Flavor.production ? 'production' : 'debug';

      // Set tracesSampleRate to 1.0 to capture 100% of transactions for tracing.
      // We recommend adjusting this value in production.
      options.tracesSampleRate = 0.1;
      // The sampling rate for profiling is relative to tracesSampleRate
      // Setting to 1.0 will profile 100% of sampled transactions:
      options.profilesSampleRate = 0.1;

      // Filter out unwanted or known non-critical errors
      options.beforeSend = (SentryEvent event, _) {
        final throwable = event.throwable;

        // Determine throwable type
        final isMap = throwable is Map;

        // Extract inner 'errors' and 'message' safely
        final dynamic errors = isMap ? throwable['errors'] : null;
        final String? errorMessage =
            errors is Map ? errors['message']?.toString() : null;
        final String? message =
            isMap ? throwable['message']?.toString() : throwable.toString();

        // List of known safe error messages and patterns
        const knownIgnoreMessages = [
          GetKeys.keyNoOpen,
          GetKeys.keyUnuthorization,
          GetKeys.keyServerTimeout,
        ];

        const knownErrorPrefixes = [
          'anda belum',
          'data absen',
          'already',
          'tidak boleh',
          'lokasi',
          'password yang anda',
        ];

        const knownExceptionNames = [
          'OperationException',
          'HttpLinkServerException',
          'ServerException',
          'PlatformException',
        ];

        // ----------- Helper Checks -----------

        bool isKnownExceptionType() =>
            throwable is HttpLinkServerException ||
            throwable is ServerException ||
            throwable is PlatformException ||
            (throwable is OperationException &&
                throwable.linkException is UnknownException);

        bool isKnownExceptionWrappedInMap() =>
            errors is OperationException ||
            errors is HttpLinkServerException ||
            errors is ServerException ||
            errors is PlatformException;

        bool isKnownErrorMessage() =>
            knownIgnoreMessages.contains(errorMessage) ||
            knownIgnoreMessages.contains(message);

        bool isKnownErrorPrefix() => knownErrorPrefixes.any(
              (prefix) => (errorMessage ?? '').toLowerCase().startsWith(prefix),
            );

        bool isKnownExceptionString() =>
            knownExceptionNames.any((e) => message?.startsWith(e) ?? false) ||
            (knownExceptionNames
                .any((e) => (errors)?.toString().startsWith(e) ?? false));

        bool isGraphQLMetadataOnly() {
          final keys = errors is Map
              ? errors.keys
              : (throwable is Map ? throwable.keys : []);
          return keys.contains('__typename');
        }

        bool isEmptyMap() => isMap && throwable.keys.isEmpty;

        // ----------- Master Ignore Rule Check -----------

        final shouldIgnore = [
          isKnownExceptionType(),
          isKnownExceptionWrappedInMap(),
          isKnownErrorMessage(),
          isKnownErrorPrefix(),
          isKnownExceptionString(),
          isGraphQLMetadataOnly(),
          isEmptyMap(),
        ].any((rule) => rule);

        // ----------- Decision -----------

        if (shouldIgnore) {
          // Do not send known or harmless errors
          return null;
        }

        // Otherwise, proceed to send
        return event;
      };
    },
    appRunner: () {
      // Initialize the locale data
      initializeDateFormatting('id_ID', null).then((_) {
        runApp(const App());
      });
    },
  );

  runApp(const App());
}
