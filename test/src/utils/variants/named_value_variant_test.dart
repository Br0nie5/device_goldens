import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('NamedValueVariant', () {
    late bool hasExecuteAdditionalSetUp;
    late bool hasExecuteAdditionalTearDown;

    late Named<String> variantValue;
    late NamedValueVariant<String> namedVariant;

    setUp(() {
      hasExecuteAdditionalSetUp = false;
      hasExecuteAdditionalTearDown = false;

      variantValue = 'value1'.named('name1');
      namedVariant = NamedValueVariant(
        {variantValue},
        additionalSetUp: (_) async {
          hasExecuteAdditionalSetUp = true;
        },
        additionalTearDown: (_, _) async {
          hasExecuteAdditionalTearDown = true;
        },
      );
    });

    test(
      'should use the value name as the variant current value name',
      () async {
        await namedVariant.setUp(variantValue);
        addTearDown(() => namedVariant.tearDown(variantValue, variantValue));

        expect(namedVariant.currentValue?.name, variantValue.name);
      },
    );

    test('should use the name field as the variant name if given', () {
      const variantName = 'Named Variant';

      expect(
        NamedValueVariant({variantValue}, name: variantName).toString(),
        variantName,
      );
      expect(NamedValueVariant({variantValue}).toString(), isNot(variantName));
    });

    test(
      'should call the additional set up callback when setting variant up',
      () async {
        await namedVariant.setUp(variantValue);
        addTearDown(() => namedVariant.tearDown(variantValue, variantValue));

        expect(hasExecuteAdditionalSetUp, isTrue);
      },
    );

    test(
      'should call the additional tear down callback when tearing variant down',
      () async {
        await namedVariant.setUp(variantValue);
        await namedVariant.tearDown(variantValue, variantValue);

        expect(hasExecuteAdditionalTearDown, isTrue);
      },
    );
  });

  group('ToNamedValueVariant', () {
    late String variantValue;
    late ValueVariant<String> variant;

    setUp(() {
      variantValue = 'value1';
      variant = ValueVariant({variantValue});
    });

    test('should link initial variant fields and methods', () async {
      final namedVariant = variant.toNamedValueVariant();
      final namedVariantValue = namedVariant.values.first;

      expect(namedVariantValue.value, variantValue);

      await namedVariant.setUp(namedVariantValue);
      addTearDown(
        () => namedVariant.tearDown(namedVariantValue, namedVariantValue),
      );

      expect(variant.currentValue, isNotNull);
    });

    test('should use the name field as the variant name if given', () {
      const variantName = 'Named Variant';

      expect(
        variant.toNamedValueVariant(name: variantName).toString(),
        variantName,
      );
      expect(variant.toNamedValueVariant().toString(), isNot(variantName));
    });
  });
}
