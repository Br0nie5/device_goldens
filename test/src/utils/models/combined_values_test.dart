import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CombinedValues', () {
    test('should be equal to another instance with the same fields', () {
      const firstInstance = CombinedValues<String, String>(
        'firstValue',
        'secondValue',
      );
      const secondInstance = CombinedValues<String, String>(
        'firstValue',
        'secondValue',
      );

      expect(firstInstance, secondInstance);
    });

    test('should not be equal to another instance with different fields', () {
      const firstInstance = CombinedValues<String, String>(
        'firstValue1',
        'secondValue1',
      );
      const secondInstance = CombinedValues<String, String>(
        'firstValue2',
        'secondValue2',
      );

      expect(firstInstance == secondInstance, isFalse);
    });
  });
}
