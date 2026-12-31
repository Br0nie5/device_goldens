import 'package:device_goldens/device_goldens.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('testAdaptiveWidgets', () {
    final initialReportTestException = reportTestException;
    final reportedExceptions = <Object>[];

    // The failure of the test is recorded instead of reported, and what the
    // test leaves behind can only be read once it is over.
    setUp(() {
      reportedExceptions.clear();
      reportTestException = (details, testDescription) =>
          reportedExceptions.add(details.exception);
    });

    tearDown(() {
      reportTestException = initialReportTestException;

      expect(reportedExceptions, [isA<StateError>()]);
      expect(debugDefaultTargetPlatformOverride, isNull);
      expect(debugDisableShadows, isTrue);
    });

    testAdaptiveWidgets(
      'Should restore the platform and the shadows after a failure',
      (tester, windowConfig) async => throw StateError('The test fails'),
      deviceConfigsOverride: {iPhone13},
    );
  });
}
