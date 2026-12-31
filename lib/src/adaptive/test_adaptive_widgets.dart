import 'package:collection/collection.dart';
import 'package:device_goldens/device_goldens.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:leak_tracker_flutter_testing/leak_tracker_flutter_testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:meta/meta.dart';

/// The devices [testAdaptiveWidgets] runs a test on by default.
final Set<WindowConfigData> deviceConfigs = {
  iPhone8,
  iPhone13,
  iPadPro,
  iPadMini,
  desktop,
  pixel5,
  pixelTablet,
};

/// Runs a widget test once per device.
///
/// The devices are the ones of [deviceConfigs], unless
/// [deviceConfigsOverride] lists others. For each of them, the window of the
/// test and the target platform are the ones of the device, and the
/// [callback] is given its [WindowConfigData], to draw what it pumps in an
/// [AdaptiveWrapper].
///
/// The [variant] is one the test has of its own, combined with the devices.
/// The other parameters are the ones of [testWidgets].
///
/// ```dart
/// testAdaptiveWidgets('should render', (tester, windowConfig) async {
///   await tester.pumpWidget(
///     AdaptiveWrapper(
///       windowConfig: windowConfig,
///       tester: tester,
///       child: const MaterialApp(home: MyScreen()),
///     ),
///   );
///
///   await tester.expectGolden<MyScreen>(windowConfig);
/// });
/// ```
@isTest
void testAdaptiveWidgets(
  String description,
  Future<void> Function(WidgetTester tester, WindowConfigData windowConfig)
  callback, {
  Set<WindowConfigData>? deviceConfigsOverride,
  bool? skip,
  Timeout? timeout,
  bool semanticsEnabled = true,
  TestVariant<Object?> variant = const DefaultTestVariant(),
  dynamic tags,
  int? retry,
  LeakTesting? experimentalLeakTesting,
}) {
  final windowVariant = NamedValueVariant(
    (deviceConfigsOverride ?? deviceConfigs)
        .map((deviceConfig) => deviceConfig.named(deviceConfig.name))
        .toSet(),
    name: 'Window',
  );

  final combinedVariants = () {
    final variants = IList([windowVariant, variant]);
    final filteredVariants = variants
        .where((variant) => variant is! DefaultTestVariant)
        .toIList();
    final filteredNamedVariants = filteredVariants.mapIndexed((
      variantIndex,
      variant,
    ) {
      if (variant is NamedValueVariant || variant is CombinedVariants) {
        return variant;
      }
      return variant.toNamedValueVariant(name: 'variant $variantIndex');
    }).toIList();

    TestVariant<Object?> returnVariant;

    if (filteredNamedVariants.isEmpty) {
      returnVariant = const DefaultTestVariant();
    } else if (filteredNamedVariants.length == 1) {
      returnVariant = filteredNamedVariants.first;
    } else {
      returnVariant = CombinedVariants(
        filteredNamedVariants[0],
        filteredNamedVariants[1],
      );
    }

    return returnVariant;
  }();

  testWidgets(
    description,
    (tester) async {
      debugDefaultTargetPlatformOverride =
          windowVariant.currentValue!.value.targetPlatform;
      debugDisableShadows = false;

      try {
        tester.configureWindow(windowVariant.currentValue!.value);

        await callback(tester, windowVariant.currentValue!.value);
      } finally {
        debugDisableShadows = true;
        debugDefaultTargetPlatformOverride = null;
      }
    },
    skip: skip,
    timeout: timeout,
    semanticsEnabled: semanticsEnabled,
    variant: combinedVariants,
    tags: tags,
    retry: retry,
    experimentalLeakTesting: experimentalLeakTesting,
  );
}
