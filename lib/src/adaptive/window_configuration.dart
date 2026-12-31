import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

/// The configuration of the window of a test as the one of a device.
extension WidgetTesterWithConfigurableWindow on WidgetTester {
  /// Gives the window of the test the size, the pixel density and the
  /// paddings of the upright device of [windowConfig], until the end of the
  /// test.
  void configureWindow(WindowConfigData windowConfig) {
    view.physicalSize = windowConfig.uprightSize * windowConfig.pixelDensity;
    view.devicePixelRatio = windowConfig.pixelDensity;
    view.padding = windowConfig.padding;
    view.viewPadding = windowConfig.padding;

    addTearDown(view.resetPadding);
    addTearDown(view.resetViewPadding);
    addTearDown(view.resetDevicePixelRatio);
    addTearDown(view.resetPhysicalSize);
    addTearDown(view.resetViewInsets);
  }

  /// Turns the device of [windowConfig] by a quarter turn: its top goes to the
  /// left, and back to the top when it already is on the left.
  ///
  /// The values of [windowConfig] become the ones of the turned device, what
  /// the `AdaptiveWrapper` draws follows, and the keyboard is open again if it
  /// was, with the focused field scrolled into view. The window must be the one
  /// of the device, as [configureWindow] and `testAdaptiveWidgets` make it.
  ///
  /// ```dart
  /// tester.rotateScreen(windowConfig);
  /// await tester.pumpAndSettle();
  ///
  /// await tester.expectGolden<MyScreen>(
  ///   windowConfig,
  ///   suffix: windowConfig.orientation.name,
  /// );
  /// ```
  void rotateScreen(WindowConfigData windowConfig) {
    final isKeyboardOpened = view.viewInsets.bottom > 0;

    view.physicalSize = windowConfig.physicalSize.flipped;
    view.viewPadding = windowConfig.padding;

    // Flutter only scrolls to the focused field when the keyboard grows, and
    // the one of a phone is smaller in landscape. On a real phone the field is
    // scrolled into view, so the keyboard is closed before it opens again.
    configureClosedKeyboardWindow(windowConfig);

    if (isKeyboardOpened) {
      configureOpenedKeyboardWindow(windowConfig);
    }
  }

  /// Gives the window of the test the insets and the padding the device of
  /// [windowConfig] has with its keyboard open.
  void configureOpenedKeyboardWindow(WindowConfigData windowConfig) {
    view.viewInsets = windowConfig.viewInsets;
    view.padding = FakeViewPadding(
      top: windowConfig.padding.top,
      left: windowConfig.padding.left,
      right: windowConfig.padding.right,
    );
  }

  /// Gives the window of the test the insets and the padding the device of
  /// [windowConfig] has with its keyboard closed.
  void configureClosedKeyboardWindow(WindowConfigData windowConfig) {
    view.resetViewInsets();
    view.padding = windowConfig.padding;
  }
}
