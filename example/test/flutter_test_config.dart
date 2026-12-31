import 'dart:async';

import 'package:device_goldens/device_goldens.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  await loadFontsFromPackage();
  await testMain();
}
