import 'package:device_goldens/device_goldens.dart';
import 'package:device_goldens/src/adaptive/widgets/device_keyboard.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// A layer drawing the keyboard of a device over its [child], while a text
/// field has the focus.
class KeyboardLayer extends StatelessWidget {
  /// Creates the keyboard layer of a device.
  const new({
    super.key,
    required this.windowConfig,
    required this.settings,
    required this.tester,
    required this.child,
  });

  /// The device whose keyboard is drawn.
  final WindowConfigData windowConfig;

  /// The brightness, the layout and the labels of the keyboard.
  final KeyboardSettings settings;

  /// The tester of the running test, whose window is resized when the
  /// keyboard opens and closes.
  final WidgetTester tester;

  /// The widget drawn under the layer.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          child,
          _KeyboardDisplay(
            windowConfig: windowConfig,
            settings: settings,
            tester: tester,
          ),
        ],
      ),
    );
  }
}

class _KeyboardDisplay extends StatefulWidget {
  const new({
    required this.windowConfig,
    required this.settings,
    required this.tester,
  });

  final WindowConfigData windowConfig;
  final KeyboardSettings settings;
  final WidgetTester tester;

  @override
  State<_KeyboardDisplay> createState() => _KeyboardDisplayState();
}

class _KeyboardDisplayState extends State<_KeyboardDisplay> {
  bool displayKeyboard = false;
  late void Function() listener;

  @override
  void initState() {
    listener = () {
      setState(() {
        final deviceHasKeyboard = widget.windowConfig.keyboard != null;

        if (!deviceHasKeyboard) {
          displayKeyboard = false;
          return widget.tester.configureClosedKeyboardWindow(
            widget.windowConfig,
          );
        }

        final focusedWidget =
            FocusManager.instance.primaryFocus?.context?.widget;

        if (focusedWidget == null) {
          displayKeyboard = false;
          return widget.tester.configureClosedKeyboardWindow(
            widget.windowConfig,
          );
        }

        final focus = focusedWidget as Focus;
        final focusNeedsInput = focus.debugLabel == '$EditableText';

        if (!focusNeedsInput) {
          displayKeyboard = false;
          return widget.tester.configureClosedKeyboardWindow(
            widget.windowConfig,
          );
        }

        displayKeyboard = true;

        return widget.tester.configureOpenedKeyboardWindow(widget.windowConfig);
      });
    };

    FocusManager.instance.addListener(listener);
    super.initState();
  }

  @override
  void dispose() {
    FocusManager.instance.removeListener(listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final keyboard = widget.windowConfig.keyboard;

    if (!displayKeyboard || keyboard == null) {
      return const SizedBox();
    }

    return Align(
      alignment: Alignment.bottomCenter,
      child: DeviceKeyboard(keyboard: keyboard, settings: widget.settings),
    );
  }
}
