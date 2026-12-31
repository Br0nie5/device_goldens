import 'package:device_goldens/device_goldens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('KeyboardLayout.fromLocale', () {
    for (final (locale, layout) in const [
      (Locale('fr'), KeyboardLayout.azerty),
      (Locale('fr', 'BE'), KeyboardLayout.azerty),
      (Locale('fr', 'CA'), KeyboardLayout.qwerty),
      (Locale('fr', 'CH'), KeyboardLayout.qwerty),
      (Locale('en'), KeyboardLayout.qwerty),
    ]) {
      test('Should return the ${layout.name} layout in $locale', () {
        expect(KeyboardLayout.fromLocale(locale), layout);
      });
    }
  });

  group('KeyboardSettings', () {
    KeyboardSettings buildSettings({required String space}) =>
        KeyboardSettings(labels: KeyboardLabels(space: space));

    test('Should be equal to other settings with the same labels', () {
      expect(buildSettings(space: 'espace'), buildSettings(space: 'espace'));
    });

    test('Should not be equal to settings with other labels', () {
      expect(
        buildSettings(space: 'espace') == buildSettings(space: 'espacio'),
        isFalse,
      );
    });
  });
}
