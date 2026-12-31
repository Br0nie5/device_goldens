import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Named', () {
    test('should be equal to another instance with the same fields', () {
      const firstInstance = Named<String>('name', 'value');
      const secondInstance = Named<String>('name', 'value');

      expect(firstInstance, secondInstance);
    });

    test('should not be equal to another instance with different fields', () {
      const firstInstance = Named<String>('name1', 'value1');
      const secondInstance = Named<String>('name2', 'value2');

      expect(firstInstance == secondInstance, isFalse);
    });
  });

  group('NamedExtension', () {
    test('should return a Named object from an object', () {
      final object = 'value'.named('name');

      expect(object, isInstanceOf<Named<String>>());
    });
  });
}
