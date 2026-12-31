import 'package:device_goldens/device_goldens.dart';
import 'package:device_goldens/src/adaptive/widgets/device_keyboard.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('DeviceKeyboard', () {
    testWidgets('Should hide its keys from the finders of a test', (
      tester,
    ) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Align(
            alignment: Alignment.bottomCenter,
            child: DeviceKeyboard(
              keyboard: iPhone13Keyboard,
              settings: const KeyboardSettings(),
            ),
          ),
        ),
      );

      expect(
        tester.getSize(find.byType(DeviceKeyboard)).height,
        iPhone13Keyboard.height,
      );
      expect(find.text('return'), findsNothing);
      expect(find.byIcon(Icons.backspace_outlined), findsNothing);
      expect(find.bySemanticsLabel('return'), findsNothing);
    });
  });
}
