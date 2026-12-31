import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meta/meta.dart';
import 'package:recase/recase.dart';

/// The golden tests of what is drawn on a simulated device.
extension Adaptive on WidgetTester {
  /// Expects the pumped [AdaptiveWrapper] to match the golden file of [T] on
  /// the device of [windowConfig].
  ///
  /// The golden file is `preview/<t>/<device>-<t>_<suffix>.png`, next to the
  /// test file, where `<t>` is the name of [T] in snake case. The [suffix]
  /// tells apart the golden files of the same [T] on the same device.
  ///
  /// When [customFinder] is given, what it finds is compared instead of the
  /// [AdaptiveWrapper]. The images of the tree are awaited first, unless
  /// [waitForImages] is false.
  ///
  /// ```dart
  /// await tester.expectGolden<MyScreen>(
  ///   windowConfig,
  ///   suffix: 'with_keyboard',
  /// );
  /// ```
  @isTest
  Future<void> expectGolden<T>(
    WindowConfigData windowConfig, {
    String? suffix,
    Finder? customFinder,
    bool waitForImages = true,
  }) async {
    final localSuffix = suffix != null ? '_${ReCase(suffix).snakeCase}' : '';

    final name = ReCase('$T');

    if (waitForImages) {
      await awaitImages();
    }

    await expectLater(
      customFinder ?? find.byType(AdaptiveWrapper),
      matchesGoldenFile(
        'preview/${name.snakeCase}/${windowConfig.name}-${name.snakeCase}$localSuffix.png',
      ),
    );
  }
}
