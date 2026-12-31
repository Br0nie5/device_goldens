import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CombinedVariants', () {
    test('should return combined and variants information when asked to '
        'describe itself', () {
      final variant1 = ValueVariant({'variant1'});
      final variant2 = ValueVariant({'variant2'});

      final combinedVariants = CombinedVariants(variant1, variant2);

      expect(
        combinedVariants.toString().contains(CombinedVariants.combinedString),
        isTrue,
      );

      expect(combinedVariants.toString().contains(variant1.toString()), isTrue);

      expect(combinedVariants.toString().contains(variant2.toString()), isTrue);
    });

    group('2 variants', () {
      const variant1value1 = 'variant1value1';
      const variant2value1 = 'variant2value1';

      final variant1 = ValueVariant({variant1value1});
      final variant2 = ValueVariant({variant2value1});

      final combinedVariants = CombinedVariants(variant1, variant2);

      testWidgets('should give access to both variants values', (_) async {
        expect(combinedVariants.currentFirstValue, variant1value1);
        expect(combinedVariants.currentSecondValue, variant2value1);
      }, variant: combinedVariants);

      testWidgets('should setup the base variants of the combined one', (
        _,
      ) async {
        expect(variant1.currentValue, variant1value1);
        expect(variant2.currentValue, variant2value1);
      }, variant: combinedVariants);
    });

    group('1 empty variant', () {
      const variantValue = 'variantValue';

      final variant = ValueVariant({variantValue});
      final emptyVariant = ValueVariant({});

      final combinedVariantsFirstOneEmpty = CombinedVariants(
        emptyVariant,
        variant,
      );

      final combinedVariantsSecondOneEmpty = CombinedVariants(
        variant,
        emptyVariant,
      );

      testWidgets(
        'should return null for first variant value when it is empty',
        (_) async {
          expect(combinedVariantsFirstOneEmpty.currentFirstValue, isNull);
        },
        variant: combinedVariantsFirstOneEmpty,
      );

      testWidgets(
        'should return null for second variant value when it is empty',
        (_) async {
          expect(combinedVariantsSecondOneEmpty.currentSecondValue, isNull);
        },
        variant: combinedVariantsSecondOneEmpty,
      );

      testWidgets(
        'should omit first variant from description when it is empty',
        (_) async {
          final combinedVariantFirstOneEmptyDescription =
              combinedVariantsFirstOneEmpty.describeValue(
                combinedVariantsFirstOneEmpty.currentValue!,
              );

          expect(
            combinedVariantFirstOneEmptyDescription.contains(
              combinedVariantsFirstOneEmpty.firstVariant.toString(),
            ),
            isFalse,
          );

          expect(
            combinedVariantFirstOneEmptyDescription.contains(
              combinedVariantsFirstOneEmpty.currentFirstValue.toString(),
            ),
            isFalse,
          );
        },
        variant: combinedVariantsFirstOneEmpty,
      );

      testWidgets(
        'should omit second variant from description when it is empty',
        (_) async {
          final combinedVariantSecondOneEmptyDescription =
              combinedVariantsSecondOneEmpty.describeValue(
                combinedVariantsSecondOneEmpty.currentValue!,
              );

          expect(
            combinedVariantSecondOneEmptyDescription.contains(
              combinedVariantsSecondOneEmpty.secondVariant.toString(),
            ),
            isFalse,
          );

          expect(
            combinedVariantSecondOneEmptyDescription.contains(
              combinedVariantsSecondOneEmpty.currentSecondValue.toString(),
            ),
            isFalse,
          );
        },
        variant: combinedVariantsSecondOneEmpty,
      );
    });

    group('More than 2 variants', () {
      test(
        'should not put CombineVariants description when describing value',
        () {
          final variant1 = ValueVariant({'variant1'});
          final variant2 = ValueVariant({'variant2'});
          final variant3 = ValueVariant({'variant3'});

          final combinedVariants1 = CombinedVariants(
            variant1,
            CombinedVariants(variant2, variant3),
          );

          expect(
            combinedVariants1
                .describeValue(combinedVariants1.values.first)
                .contains(CombinedVariants.combinedString),
            isFalse,
          );

          final combinedVariants2 = CombinedVariants(
            CombinedVariants(variant1, variant2),
            variant3,
          );

          expect(
            combinedVariants2
                .describeValue(combinedVariants2.values.first)
                .contains(CombinedVariants.combinedString),
            isFalse,
          );
        },
      );
    });
  });
}
