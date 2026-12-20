import 'dart:async';

import 'package:wayv/app/widgets/route_canvas.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  // Looping map motion never settles; tests use the still map.
  RouteCanvas.ambient = false;
  await testMain();
}
