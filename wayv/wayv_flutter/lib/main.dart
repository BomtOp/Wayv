// Serverpod's Flutter packages still build on package:material_ui/material_ui.dart.
// ignore: deprecated_member_use
import 'package:material_ui/material_ui.dart';

import 'app/app.dart';
import 'app/screens/judge.dart';
import 'client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeClient();
  // Judges scan a QR code that opens the web app as /?judge=<rideGroupId>.
  final judgeRide = int.tryParse(Uri.base.queryParameters['judge'] ?? '');
  if (judgeRide != null) {
    runApp(JudgeApp(rideGroupId: judgeRide));
    return;
  }
  runApp(const RoutiqApp());
}
