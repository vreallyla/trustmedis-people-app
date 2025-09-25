import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:sentry_flutter/sentry_flutter.dart';
import 'package:trustmedis_careezy/common/constants/config.dart';
import 'package:graphql/client.dart';
import 'package:trustmedis_careezy/common/constants/keys.dart';
import 'package:trustmedis_careezy/common/constants/routes_keys.dart';

import 'package:trustmedis_careezy/common/controllers/auth_global_controller.dart';
import 'package:trustmedis_careezy/common/controllers/dialog_message_controller.dart';
import 'package:trustmedis_careezy/common/controllers/loading_controller.dart';
import 'package:trustmedis_careezy/common/controllers/storage_controller.dart';
import 'package:trustmedis_careezy/common/controllers/validate_controller.dart';
import 'package:trustmedis_careezy/common/models/dialog_message_model.dart';
import 'package:trustmedis_careezy/common/queries/auth_query.dart';
import 'package:trustmedis_careezy/common/utils/bool_helpers.dart';
import 'package:trustmedis_careezy/common/utils/datetime_helpers.dart';
import 'package:trustmedis_careezy/common/utils/device_info_helpers.dart';
import 'package:trustmedis_careezy/common/utils/internet_checker.dart';
import 'package:trustmedis_careezy/common/utils/log.dart';
import 'package:http/http.dart' as http;

class TimeoutHttpClient extends http.BaseClient {
  final http.Client _inner;
  final Duration timeout;

  TimeoutHttpClient(this._inner, this.timeout);

  @override
  Future<http.StreamedResponse> send(http.BaseRequest request) {
    return _inner.send(request).timeout(timeout);
  }
}

class GraphQLHelper {
  // Controllers for managing authentication, loading, dialog messages, and validation
  final auth = Get.find<AuthCredentialController>();
  final loadingC = Get.find<LoadingController>();
  final dialogC = Get.find<DialogMessageConttroler>();
  final validateC = Get.find<ValidateController>();

  // HTTP link for GraphQL client
  final HttpLink httpLink = HttpLink(
    dotenv.env['GRAPHQL_URL'] ?? '',
    httpClient: TimeoutHttpClient(
      http.Client(),
      const Duration(seconds: 30),
    ),
  );

  // Method to get GraphQL client with optional token and branch headers
  Future<GraphQLClient> _getGraphQLClient({
    bool useToken = true,
    bool useBranch = false,
    required Map<String, String> headers,
  }) async {
    try {
      final String? branchCode = auth.vars.value.branch;

      Logger().info(branchCode, title: 'branch code');

      // Check if branch is valid
      // if ((useBranch && branchCode == null) ||
      //     (branchCode != null &&
      //         branchCode.isNotEmpty &&
      //         !BranchModel().checkBranchValid(branchCode))) {
      //   throw 'branch code not found';
      // }

      final Link link = HttpLink(
        dotenv.env['GRAPHQL_URL'] ?? '',
        defaultHeaders: {
          ...(useToken
              ? {
                  'Authorization': 'Bearer ${auth.vars.value.token}',
                }
              : {}),
          ...(useBranch && branchCode != null
              ? {
                  'x-client-code': branchCode,
                }
              : {}),
          ...headers,
        },
      );

      return GraphQLClient(
        cache: GraphQLCache(),
        link: link,
      );
    } catch (e) {
      // Show dialog error with state management
      dialogC.add(
        DialogMessageModel(
            message: e.toString(), typeMsg: DialogMessageType.error),
      );
      Logger().error(e.toString());
      rethrow;
    }
  }

  // Method to check and refresh JWT credentials
  Future<void> checkNRefreshJwtCred() async {
    final token = auth.vars.value.token;
    final reqDateTime = StorageController().getLastReqJwt();
    final DateTime dueToRefreshToken =
        dateAddTime(from: reqDateTime, minutes: 120);
    final DateTime startToRefreshToken =
        dateAddTime(from: reqDateTime, minutes: 105);

    Logger().info({
      'token': token,
      'reqDateTime': reqDateTime,
      'hasntToken': token == null,
      'more120': [
        BoolHelpers.dateGt(from: startToRefreshToken),
        startToRefreshToken
      ], // < 15 minutes
      'less105': [BoolHelpers.dateGt(to: dueToRefreshToken), dueToRefreshToken],
    }, title: 'last token');

    // Check for refresh token JWT
    if (token == null ||
            BoolHelpers.dateGt(from: startToRefreshToken) || // < 15 minutes
            BoolHelpers.dateGt(to: dueToRefreshToken) // > 25 minutes
        ) {
      return; // debug mode
    }

    await StorageController().setDeviceId();
    await StorageController().updateFcmCredentials();

    final fetch = await run(
      AuthQuery.refreshToken,
      withoutRefreshJwtCred: true,
      variables: {
        "token": token,
        "deviceId": StorageController().getDeviceId(),
        "tokenFcm": StorageController().getFcmCredentials(),
        "deviceInfo": await DeviceInfo.deviceName(),
      },
    );

    if (fetch == null) return;

    StorageController().setLastReqJwt();

    final Map<String, dynamic> response = fetch;
    final newToken = response['token'];

    Logger().info(newToken, title: 'last token');

    if (newToken == null && newToken is! String) return;

    auth.vars.value.token = newToken;
    StorageController().setToken(newToken);
    Logger().info(auth.vars.value.token, title: 'set token');
  }

  // Method to run GraphQL queries and mutations
  Future<Map<String, dynamic>?> run(String queryString,
      {Map<String, dynamic> variables = const {},
      String? loadingKey,
      String? validateKey,
      bool? useToken = true,
      bool showQuery = false,
      bool isMutate = false,
      bool showError = true,
      bool useBranch = true,
      bool showAll = false,
      bool withoutRefreshJwtCred = false,
      Map<String, String> headers = const {}}) async {
    final startTime = DateTime.now();

    try {
      // Print query
      if (showQuery || queryString.contains('mutation ')) {
        Logger().info({
          'url': dotenv.env['GRAPHQL_URL'],
          'query': queryString,
          'variables': variables
        }, title: 'query vars');
      }

      if (loadingKey != null) {
        loadingC.setTrue(loadingKey);
      }

      if (!(await InternetChecker().hasInternet())) {
        if (loadingKey != null) {
          await Future.delayed(const Duration(milliseconds: 250));

          loadingC.setFalse(loadingKey);
          await Future.delayed(const Duration(milliseconds: 100));
        }
        Logger().error('no internet');

        final repeat = await Get.toNamed(RouteKeys().errorNoInternet);

        if (repeat != true) throw {'message': GetKeys.keyNoOpen};

        return run(
          queryString,
          variables: variables,
          loadingKey: loadingKey,
          validateKey: validateKey,
          useToken: useToken,
          isMutate: isMutate,
          showError: showError,
          useBranch: useBranch,
          withoutRefreshJwtCred: withoutRefreshJwtCred,
          headers: headers,
        );
      }

      Logger().info({
        'duration': '${DateTime.now().difference(startTime).inMilliseconds} ms',
      }, title: 'check internet');

      bool isValidateError = false;

      // Recursive call to refresh JWT credentials if needed
      if (!withoutRefreshJwtCred) {
        await checkNRefreshJwtCred();
      }

      // Set last fetch time for refresh token JWT
      StorageController().setLastFetched();

      // Remove validation errors from state management
      if (validateKey != null) {
        validateC.removeValidate(validateKey);
      }

      GraphQLClient client = await _getGraphQLClient(
        useToken: useToken ?? false,
        headers: headers,
        useBranch: useBranch,
      );

      final QueryResult result = isMutate
          ? await client.mutate(MutationOptions(
              document: gql(queryString),
              variables: variables,
            ))
          : await client.query(QueryOptions(
              document: gql(queryString),
              variables: variables,
            ));

      // Set loading state to false if loading key is provided
      if (loadingKey != null) loadingC.setFalse(loadingKey);

      // Handle successful fetch
      if (result.data != null) {
        final String key = (result.data!.keys)
            .where((element) => element.toString() != '__typename')
            .first;

        Logger().info({result.data![key], key}, title: 'query response');

        if (showAll) {
          return {'data': result.data![key]};
        }

        final response = result.data![key] is List
            ? result.data![key][0]
            : result.data![key];

        if (response == null ||
            response['__typename'].toString().toLowerCase() == 'error') {
          if (showError) {
            dialogC.add(DialogMessageModel(
                message: (response ?? {})['message'] ?? 'something errors',
                typeMsg: DialogMessageType.error));
          }
          throw (response ?? {});
        }

        return response;
      }

      // Handle errors
      String error = 'something errors';

      if (result.exception != null) {
        Logger().error(
          {'default': result.exception},
          title: 'query error',
        );
      }

      Map<String, dynamic>? rawException =
          result.exception!.raw is List ? result.exception!.raw![0] : null;
      Logger().error(
        {'raw': rawException, 'rawList': result.exception!.raw},
        title: 'query error raw',
      );

      // Case 1: GraphQL errors
      if ((result.exception as OperationException).graphqlErrors.isNotEmpty &&
          (result.exception as OperationException)
              .graphqlErrors
              .first
              .message
              .isNotEmpty) {
        error = (result.exception as OperationException)
            .graphqlErrors
            .first
            .message;
      }

      // Case 2: Server exceptions
      if ((result.exception as OperationException).linkException != null &&
          (result.exception as OperationException).linkException
              is ServerException) {
        final exc = ((result.exception as OperationException).linkException
            as ServerException);

        if (exc.parsedResponse != null &&
            exc.parsedResponse!.errors!.isNotEmpty) {
          error = exc.parsedResponse!.errors!.first.message;
        } else if (exc.originalException != null) {
          error = exc.originalException.toString();
        }
      }

      // Handle validation errors
      if (rawException != null &&
          rawException.keys.contains('errors') &&
          rawException['errors'] is List) {
        // Parse list to map
        Map<String, List<String>> validateMap = {
          for (var v in rawException['errors'])
            v['field']: (((v['messages'] ?? []) as List<dynamic>)
                .map((e) => e.toString())
                .toList())
        };

        Logger().info({validateMap, validateKey}, title: 'error map');

        isValidateError = true;

        // Write validation errors to state management
        if (validateKey != null) {
          validateC.setValidate(validateKey, validateMap);
        }
      }

      // Redirect to login if unauthorized
      if ((!Config.isDev &&
              ['invalid signature', 'jwt must be provided'].contains(error)) ||
          ['Unauthorized'].contains(error) ||
          ['session not found'].contains(error)) {
        Future.delayed(const Duration(milliseconds: 250), () {
          if (['session not found'].contains(error)) {
            dialogC.add(const DialogMessageModel(
              message:
                  'Sesi telah di-reset atau kadaluarsa. silakan masuk lagi',
              title: 'Sesi tidak ditemukan',
              typeMsg: DialogMessageType.error,
            ));
          } else {
            dialogC.add(const DialogMessageModel(
              message: 'Silakan masuk lagi',
              title: 'Sesi Habis',
              typeMsg: DialogMessageType.error,
            ));
          }
        });
        auth.removeAuth();
        throw {'message': GetKeys.keyUnuthorization};
      } else if (showError && !isValidateError) {
        if ("jwt expired" == error) {
          Future.delayed(const Duration(milliseconds: 250), () {
            dialogC.add(const DialogMessageModel(
              message: 'Silakan masuk lagi',
              title: 'Sesi Habis',
              typeMsg: DialogMessageType.error,
            ));
          });
          auth.removeAuth();
          throw {'message': GetKeys.keyUnuthorization};
        } else {
          dialogC.add(DialogMessageModel(
              message: error, typeMsg: DialogMessageType.error));
        }
      }

      // handle error server not reached then redirect to screen message
      if (result.exception.toString().contains('ServerException')) {
        if (loadingKey != null) loadingC.setFalse(loadingKey);

        Get.toNamed(RouteKeys().errorServerNoReacted);

        throw {'message': GetKeys.keyServerTimeout};
      }

      throw (rawException ?? {});
    } catch (e, i) {
      if (loadingKey != null) loadingC.setFalse(loadingKey);

      if (![GetKeys.keyNoOpen, GetKeys.keyUnuthorization]
          .contains(e is Map ? e['message'] : '')) {
        await Sentry.captureException(
          {
            'payload': {
              'url': dotenv.env['GRAPHQL_URL'],
              'query': queryString,
              'variables': {
                ...variables,
                ...(variables['password'] != null ? {'password': '*****'} : {})
              },
              'employees': {
                'id': auth.vars.value.employeeId,
                'name': auth.vars.value.employeeName,
                'email': auth.vars.value.email,
              }
            },
            'errors': e
          },
          stackTrace: i,
        );
      }

      Logger().error([e, i], title: 'error last');

      return Future.error(e);
    }
  }
}

class GraphQLPlainHelper {
  // Controllers for managing storage, loading, dialog messages, and validation
  final storageC = StorageController();
  final loadingC = Get.find<LoadingController>();
  final dialogC = Get.find<DialogMessageConttroler>();
  final validateC = Get.find<ValidateController>();

  // HTTP link for GraphQL client
  final HttpLink httpLink = HttpLink(
    dotenv.env['GRAPHQL_URL'] ?? '',
  );

  // Method to get GraphQL client with optional token and branch headers
  Future<GraphQLClient> _getGraphQLClient({
    bool useToken = true,
    bool useBranch = false,
    required Map<String, String> headers,
  }) async {
    try {
      final String? branchCode = storageC.getBranch();

      Logger().info(branchCode, title: 'branch code');

      // Check if branch is valid
      // if ((useBranch && branchCode == null) ||
      //     (branchCode != null &&
      //         branchCode.isNotEmpty &&
      //         !BranchModel().checkBranchValid(branchCode))) {
      //   throw 'branch code not found';
      // }

      final Link link = HttpLink(
        dotenv.env['GRAPHQL_URL'] ?? '',
        defaultHeaders: {
          ...(useToken && storageC.getToken() != null
              ? {
                  'Authorization': 'Bearer ${storageC.getToken()}',
                }
              : {}),
          ...(useBranch && branchCode != null
              ? {
                  'x-client-code': branchCode,
                }
              : {}),
          ...headers,
        },
      );

      return GraphQLClient(
        cache: GraphQLCache(),
        link: link,
      );
    } catch (e) {
      // Show dialog error with state management
      dialogC.add(
        DialogMessageModel(
            message: e.toString(), typeMsg: DialogMessageType.error),
      );
      Logger().error(e.toString());
      rethrow;
    }
  }

  // Method to run GraphQL queries and mutations
  Future<Map<String, dynamic>?> run(
    String queryString, {
    Map<String, dynamic> variables = const {},
    String? loadingKey,
    String? validateKey,
    bool? useToken = true,
    bool isMutate = false,
    bool showError = true,
    bool useBranch = true,
    Map<String, String> headers = const {},
  }) async {
    final startTime = DateTime.now();

    try {
      // Print query
      Logger().info({queryString, variables}, title: 'query vars');

      bool isValidateError = false;

      // Set loading state to true if loading key is provided
      if (loadingKey != null) loadingC.setTrue(loadingKey);

      // Remove validation errors from state management
      if (validateKey != null) {
        validateC.removeValidate(validateKey);
      }

      GraphQLClient client = await _getGraphQLClient(
        useToken: useToken ?? false,
        headers: headers,
        useBranch: useBranch,
      );
      final QueryResult result = isMutate
          ? await client.mutate(MutationOptions(
              document: gql(queryString),
              variables: variables,
            ))
          : await client.query(QueryOptions(
              document: gql(queryString),
              variables: variables,
            ));

      // Set loading state to false if loading key is provided
      if (loadingKey != null) loadingC.setFalse(loadingKey);

      // Handle successful fetch
      if (result.data != null) {
        final String key = (result.data!.keys)
            .where((element) => element.toString() != '__typename')
            .first;

        Logger().info({result.data![key], key}, title: 'query response');

        final response = result.data![key] is List
            ? result.data![key][0]
            : result.data![key];

        if (response == null ||
            response['__typename'].toString().toLowerCase() == 'error') {
          if (showError) {
            dialogC.add(DialogMessageModel(
                message: (response ?? {})['message'] ?? 'something errors',
                typeMsg: DialogMessageType.error));
          }
          throw (response ?? {});
        }

        return response;
      }

      // Handle errors
      String error = 'something errors';

      Logger().error(
        {
          'default': result.exception,
        },
        title: 'query error',
      );

      Map<String, dynamic>? rawException =
          result.exception!.raw is List ? result.exception!.raw![0] : null;
      Logger().error(
        {'raw': rawException, 'rawList': result.exception!.raw},
        title: 'query error raw',
      );

      // Case 1: GraphQL errors
      if ((result.exception as OperationException).graphqlErrors.isNotEmpty &&
          (result.exception as OperationException)
              .graphqlErrors
              .first
              .message
              .isNotEmpty) {
        error = (result.exception as OperationException)
            .graphqlErrors
            .first
            .message;
      }

      // Case 2: Server exceptions
      if ((result.exception as OperationException).linkException != null &&
          (result.exception as OperationException).linkException
              is ServerException) {
        final exc = ((result.exception as OperationException).linkException
            as ServerException);

        if (exc.parsedResponse != null &&
            exc.parsedResponse!.errors!.isNotEmpty) {
          error = exc.parsedResponse!.errors!.first.message;
        } else if (exc.originalException != null) {
          error = exc.originalException.toString();
        }
      }

      // Handle validation errors
      if (rawException != null &&
          rawException.keys.contains('errors') &&
          rawException['errors'] is List) {
        // Parse list to map
        Map<String, List<String>> validateMap = {
          for (var v in rawException['errors'])
            v['field']: (((v['messages'] ?? []) as List<dynamic>)
                .map((e) => e.toString())
                .toList())
        };

        Logger().info({validateMap, validateKey}, title: 'error map');

        isValidateError = true;

        // Write validation errors to state management
        if (validateKey != null) {
          validateC.setValidate(validateKey, validateMap);
        }
      }

      // Redirect to login if unauthorized
      if ((!Config.isDev &&
              ['invalid signature', 'jwt must be provided'].contains(error)) ||
          ['Unauthorized'].contains(error)) {
        Future.delayed(const Duration(milliseconds: 250), () {
          dialogC.add(const DialogMessageModel(
            message: 'Silakan masuk lagi',
            title: 'Sesi Habis',
            typeMsg: DialogMessageType.error,
          ));
        });
        Get.offAllNamed(RouteKeys().auth);
      } else if (showError && !isValidateError) {
        dialogC.add(DialogMessageModel(
            message: error, typeMsg: DialogMessageType.error));
      }

      throw (rawException ?? {});
    } catch (e, i) {
      await Sentry.captureException(
        {
          'duration':
              '${DateTime.now().difference(startTime).inMilliseconds} ms',
          'payload': {
            'url': dotenv.env['GRAPHQL_URL'],
            'query': queryString,
            'variables': {
              ...variables,
              ...(variables['password'] != null ? {'password': '*****'} : {})
            }
          },
          'errors': e
        },
        stackTrace: i,
      );

      Logger().error(e, title: 'error');

      return Future.error(e);
    }
  }
}
