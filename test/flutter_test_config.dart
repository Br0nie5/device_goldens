import 'dart:async';

import 'package:device_goldens/device_goldens.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  await loadFontsFromPackage(
    package: Package(name: 'device_goldens', relativePath: 'test/fixtures'),
  );
  await testMain();
}
