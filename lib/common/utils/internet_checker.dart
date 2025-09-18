// pubspec.yaml
// connectivity_plus: ^6.0.5
// http: ^1.2.2

import 'dart:async';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:connectivity_plus/connectivity_plus.dart';

class InternetChecker {
  InternetChecker({
    this.endpoints204 = const [
      'https://www.gstatic.com/generate_204',
      'https://www.google.com/generate_204',
    ],
    this.dnsHosts = const [
      '1.1.1.1', // Cloudflare
      '8.8.8.8', // Google
    ],
    this.perProbeTimeout = const Duration(milliseconds: 900),
    this.overallTimeout = const Duration(seconds: 2),
  });

  /// List of HTTP 204 endpoints to check.
  final List<String> endpoints204;

  /// List of DNS server IP addresses for socket checks.
  final List<String> dnsHosts;

  /// Timeout for each individual probe (HTTP or DNS).
  final Duration perProbeTimeout;

  /// Maximum time to wait before giving up completely.
  final Duration overallTimeout;

  /// Checks if the device has actual internet access (not just network connection).
  Future<bool> hasInternet() async {
    final completer = Completer<bool>();
    final timers = <Timer>[];

    void completeIfNotDone(bool value) {
      if (!completer.isCompleted) completer.complete(value);
    }

    // Global timeout to ensure the function never hangs too long.
    timers.add(Timer(overallTimeout, () => completeIfNotDone(false)));

    // Run HTTP 204 probes in parallel.
    for (final url in endpoints204) {
      unawaited(_http204(url).then((ok) {
        if (ok) completeIfNotDone(true);
      }).timeout(perProbeTimeout, onTimeout: () => null));
    }

    // Run DNS socket probes in parallel.
    for (final host in dnsHosts) {
      unawaited(_dnsSocket(host).then((ok) {
        if (ok) completeIfNotDone(true);
      }).timeout(perProbeTimeout, onTimeout: () => null));
    }

    final result = await completer.future;

    // Cancel all timers to avoid memory leaks.
    for (final t in timers) {
      if (t.isActive) t.cancel();
    }
    return result;
  }

  /// Check an HTTP endpoint that returns status code 204.
  Future<bool> _http204(String url) async {
    try {
      final res = await http.head(Uri.parse(url));
      return res.statusCode == 204;
    } catch (_) {
      return false;
    }
  }

  /// Try connecting to a DNS server on port 53.
  Future<bool> _dnsSocket(String host) async {
    try {
      final socket = await Socket.connect(host, 53, timeout: perProbeTimeout);
      socket.destroy();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Continuous internet status stream:
  /// Emits true/false on network changes after verification.
  Stream<bool> internetStatusStream({
    Duration debounce = const Duration(milliseconds: 200),
  }) async* {
    // Emit initial status.
    yield await hasInternet();

    // Listen to connectivity changes.
    await for (final _ in Connectivity().onConnectivityChanged) {
      // Small delay to stabilize network state before checking.
      await Future<void>.delayed(debounce);
      yield await hasInternet();
    }
  }
}
