import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('KeyboardRowData', () {
    test('Should be equal to another row with the same keys', () {
      const settings = KeyboardSettings();

      expect(
        iPhone13Keyboard.buildRows(settings),
        iPhone13Keyboard.buildRows(settings),
      );
    });

    test('Should not be equal to a row with other letters', () {
      final [qwertyTopRow, ...] = iPhone13Keyboard.buildRows(
        const KeyboardSettings(),
      );
      final [azertyTopRow, ...] = iPhone13Keyboard.buildRows(
        const KeyboardSettings(layout: KeyboardLayout.azerty),
      );

      expect(qwertyTopRow == azertyTopRow, isFalse);
    });
  });
}
