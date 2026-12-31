import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('Adaptive', () {
    testAdaptiveWidgets(
      'should create multiple goldens preview for each devices configs',
      (tester, windowConfig) async {
        final widget = AdaptiveWrapper(
          windowConfig: windowConfig,
          tester: tester,
          child: const MaterialApp(
            debugShowCheckedModeBanner: false,
            home: Scaffold(
              body: Center(
                child: Text(
                  'Hello',
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    package: 'device_goldens',
                    fontWeight: FontWeight.normal,
                    fontSize: 36,
                    height: 1.22,
                    letterSpacing: 0,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
        );

        await tester.pumpWidget(widget);

        await tester.expectGolden(windowConfig);
      },
    );

    testAdaptiveWidgets('should create previews with keyboard on', (
      tester,
      windowConfig,
    ) async {
      final widget = AdaptiveWrapper(
        windowConfig: windowConfig,
        tester: tester,
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(body: Center(child: TextField())),
        ),
      );

      await tester.pumpWidget(widget);

      await tester.tap(find.byType(TextField));
      await tester.pumpAndSettle();

      await tester.expectGolden(windowConfig, suffix: 'with_keyboard');
    });

    testAdaptiveWidgets(
      'Should draw the keyboard with the given settings',
      (tester, windowConfig) async {
        await tester.pumpWidget(
          AdaptiveWrapper(
            windowConfig: windowConfig,
            tester: tester,
            keyboardSettings: const KeyboardSettings(
              brightness: Brightness.dark,
              layout: KeyboardLayout.azerty,
              labels: KeyboardLabels(
                space: 'espace',
                enter: 'retour',
                delete: 'supprimer',
                capsLock: 'verr. maj.',
                shift: 'maj',
              ),
            ),
            child: const MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(body: Center(child: TextField())),
            ),
          ),
        );

        await tester.tap(find.byType(TextField));
        await tester.pumpAndSettle();

        await tester.expectGolden(
          windowConfig,
          suffix: 'with_dark_azerty_keyboard',
        );
      },
      deviceConfigsOverride: {
        iPhone8,
        iPhone13,
        iPadPro,
        iPadMini,
        pixel5,
        pixelTablet,
      },
    );
  });

  group('Rotation', () {
    testAdaptiveWidgets(
      'Should draw the device turned during the test, with its keyboard open',
      (tester, windowConfig) async {
        await tester.pumpWidget(
          AdaptiveWrapper(
            windowConfig: windowConfig,
            tester: tester,
            child: const MaterialApp(
              debugShowCheckedModeBanner: false,
              home: Scaffold(
                backgroundColor: Colors.amber,
                body: SafeArea(
                  child: ColoredBox(
                    color: Colors.white,
                    child: Center(child: TextField()),
                  ),
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.byType(TextField));
        await tester.pumpAndSettle();

        tester.rotateScreen(windowConfig);
        await tester.pumpAndSettle();

        await tester.expectGolden(
          windowConfig,
          suffix: '${windowConfig.orientation.name}_with_keyboard',
        );

        FocusManager.instance.primaryFocus?.unfocus();
        await tester.pumpAndSettle();

        await tester.expectGolden(
          windowConfig,
          suffix: windowConfig.orientation.name,
        );
      },
      deviceConfigsOverride: {
        iPhone8,
        iPhone13,
        iPadPro,
        iPadMini,
        pixel5,
        pixelTablet,
      },
    );

    testAdaptiveWidgets(
      'Should keep the focused field above the keyboard of the turned device',
      (tester, windowConfig) async {
        await tester.pumpWidget(
          AdaptiveWrapper(
            windowConfig: windowConfig,
            tester: tester,
            child: MaterialApp(
              home: Scaffold(
                body: ListView(
                  children: const [
                    SizedBox(height: 200),
                    TextField(),
                    SizedBox(height: 1000),
                  ],
                ),
              ),
            ),
          ),
        );
        await tester.tap(find.byType(TextField));
        await tester.pumpAndSettle();

        tester.rotateScreen(windowConfig);
        await tester.pumpAndSettle();

        expect(find.byType(TextField).hitTestable(), findsOneWidget);
      },
      deviceConfigsOverride: {pixel5},
    );
  });

  group('Variants', () {
    final customVariant = ValueVariant({'value1', 'value2'});

    testAdaptiveWidgets('should allow me to add custom variants', (
      tester,
      windowConfig,
    ) async {
      final variantValue = customVariant.currentValue!;

      final widget = AdaptiveWrapper(
        windowConfig: windowConfig,
        tester: tester,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            body: Center(
              child: Text(
                'Hello with variant value: $variantValue',
                style: const TextStyle(
                  fontFamily: 'Poppins',
                  package: 'device_goldens',
                  fontWeight: FontWeight.normal,
                  fontSize: 36,
                  height: 1.22,
                  letterSpacing: 0,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        ),
      );

      await tester.pumpWidget(widget);

      await tester.expectGolden(
        windowConfig,
        suffix: 'custom_variant_$variantValue',
      );
    }, variant: customVariant);
  });
}
