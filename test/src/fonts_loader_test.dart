import 'dart:io';

import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('loadFontsFromPackage', () {
    test(
      'Should accept that the tested package has no fonts directory',
      () async {
        await expectLater(loadFontsFromPackage(), completes);
      },
    );

    test(
      'Should throw when the given package has no fonts directory',
      () async {
        await expectLater(
          loadFontsFromPackage(package: Package(relativePath: 'unknown')),
          throwsA(isA<FileSystemException>()),
        );
      },
    );
  });
}
