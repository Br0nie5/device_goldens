import 'package:device_goldens/device_goldens.dart';
import 'package:device_goldens_example/sign_in_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('SignInScreen', () {
    final brightnessVariant = NamedValueVariant({
      Brightness.light.named('light'),
      Brightness.dark.named('dark'),
    }, name: 'Brightness');

    testAdaptiveWidgets('Should draw the screen on every device', (
      tester,
      windowConfig,
    ) async {
      final brightness = brightnessVariant.currentValue!;

      await tester.pumpSignInScreen(windowConfig, brightness: brightness.value);

      await tester.expectGolden<SignInScreen>(
        windowConfig,
        suffix: brightness.name,
      );
    }, variant: brightnessVariant);

    testAdaptiveWidgets('Should keep the form visible above the keyboard', (
      tester,
      windowConfig,
    ) async {
      await tester.pumpSignInScreen(windowConfig);

      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();

      await tester.expectGolden<SignInScreen>(
        windowConfig,
        suffix: 'with_keyboard',
      );
    }, deviceConfigsOverride: {iPhone13, pixel5});

    testAdaptiveWidgets('Should follow the device when it is turned', (
      tester,
      windowConfig,
    ) async {
      await tester.pumpSignInScreen(windowConfig);

      tester.rotateScreen(windowConfig);
      await tester.pumpAndSettle();

      await tester.expectGolden<SignInScreen>(
        windowConfig,
        suffix: windowConfig.orientation.name,
      );
    }, deviceConfigsOverride: {iPhone13, iPadPro});
  });
}

extension on WidgetTester {
  Future<void> pumpSignInScreen(
    WindowConfigData windowConfig, {
    Brightness brightness = Brightness.light,
  }) => pumpWidget(
    AdaptiveWrapper(
      windowConfig: windowConfig,
      tester: this,
      keyboardSettings: KeyboardSettings(brightness: brightness),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData(brightness: brightness, fontFamily: 'Poppins'),
        home: const SignInScreen(),
      ),
    ),
  );
}
