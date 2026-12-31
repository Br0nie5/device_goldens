import 'package:device_goldens/device_goldens.dart';
import 'package:device_goldens/src/adaptive/widgets/layers/hardware_layer.dart';
import 'package:device_goldens/src/adaptive/widgets/layers/keyboard_layer.dart';
import 'package:device_goldens/src/adaptive/widgets/layers/system_layer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A widget drawing what a device shows over its [child].
///
/// From top to bottom: its hardware ([HardwareLayer]), its system
/// ([SystemLayer]) and its keyboard ([KeyboardLayer]).
class AdaptiveWrapper extends StatelessWidget {
  /// Creates the simulation of a device around [child].
  const new({
    super.key,
    required this.child,
    required this.windowConfig,
    required this.tester,
    this.keyboardSettings = const KeyboardSettings(),
  });

  /// The widget drawn under the layers of the device.
  final Widget child;

  /// The device to simulate.
  final WindowConfigData windowConfig;

  /// The tester of the running test, whose window is resized when the
  /// keyboard opens and closes.
  final WidgetTester tester;

  /// The brightness of the device, and the layout and the labels of its
  /// keyboard.
  ///
  /// The [KeyboardSettings.brightness] sets the colors of the keyboard and of
  /// the home indicator, which is drawn even when the keyboard is closed. Give
  /// it the brightness of [child], otherwise the home indicator can't be seen.
  final KeyboardSettings keyboardSettings;

  @override
  Widget build(BuildContext context) {
    // The values of the device change with the window, which only rebuilds the
    // widgets depending on its size.
    MediaQuery.sizeOf(context);

    return HardwareLayer(
      windowConfig: windowConfig,
      child: SystemLayer(
        windowConfig: windowConfig,
        brightness: keyboardSettings.brightness,
        child: KeyboardLayer(
          windowConfig: windowConfig,
          settings: keyboardSettings,
          tester: tester,
          child: child,
        ),
      ),
    );
  }
}
