import 'dart:async';

import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_flutter/serverpod_flutter.dart';
import 'package:wayv_client/wayv_client.dart';

// When you are running the app on a physical device, you need to set the
// server URL to the IP address of your computer. You can find the IP
// address by running `ipconfig` on Windows or `ifconfig` on Mac/Linux.
//
// You can set the variable when running or building your app like this:
// E.g. `flutter run --dart-define=SERVER_URL=https://api.example.com/`.
//
// Otherwise, the server URL is fetched from the assets/config.json file or
// defaults to http://$localhost:8080/ if not found.
final serverUrl = getServerUrl();

/// Sets up a global client object that can be used to talk to the server from
/// anywhere in our app. The client is generated from your server code
/// and is set up to connect to a Serverpod running on a local server on
/// the default port. You will need to modify this to connect to staging or
/// production servers.
/// In a larger app, you may want to use the dependency injection of your choice
/// instead of using a global client object. This is just a simple example.
late final Client client;

/// Non-null once [initializeClient] has run; null in offline widget tests.
Client? maybeClient;

Future<void> initializeClient() async {
  _apiUrl = await serverUrl;
  client = Client(_apiUrl!)
    ..connectivityMonitor = FlutterConnectivityMonitor()
    ..authSessionManager = FlutterAuthSessionManager();
  maybeClient = client;
  unawaited(client.auth.initialize());
}

String? _apiUrl;

/// Base URL of the Flutter web app served by the Serverpod web server, used
/// for the judges' QR code. Override with `--dart-define=WEB_URL=...`.
String webAppBaseUrl() {
  const override = String.fromEnvironment('WEB_URL');
  if (override.isNotEmpty) {
    return override.endsWith('/') ? override : '$override/';
  }
  final api = Uri.tryParse(_apiUrl ?? '');
  if (api == null || api.host.isEmpty) {
    return 'https://wayvitis.serverpod.space/';
  }
  // Serverpod Cloud: https://<project>.api.serverpod.space -> https://<project>.serverpod.space
  if (api.host.contains('.api.')) {
    return Uri(
      scheme: api.scheme,
      host: api.host.replaceFirst('.api.', '.'),
      path: '/',
    ).toString();
  }
  // Local runner: API on :8080, web server on :8082.
  if (api.port == 8080) {
    return Uri(
      scheme: api.scheme,
      host: api.host,
      port: 8082,
      path: '/',
    ).toString();
  }
  return Uri(
    scheme: api.scheme,
    host: api.host,
    port: api.port,
    path: '/',
  ).toString();
}
