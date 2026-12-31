import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:meta/meta.dart';

/// A [TestVariant] running a test for every combination of the values of
/// two variants.
///
/// A variant with no value is left out of the combinations. To combine more
/// than two variants, combine a [CombinedVariants] with another variant.
///
/// ```dart
/// final variants = CombinedVariants(themeModeVariant, localeVariant);
///
/// testWidgets('should render', (tester) async {
///   final themeMode = variants.currentFirstValue;
///   final locale = variants.currentSecondValue;
/// }, variant: variants);
/// ```
class CombinedVariants<TFirstValue, TSecondValue>
    extends TestVariant<CombinedValues<TFirstValue?, TSecondValue?>> {
  /// Creates the combination of [firstVariant] and [secondVariant].
  new(this.firstVariant, this.secondVariant);

  /// What the description of a [CombinedVariants] starts with.
  @visibleForTesting
  static String get combinedString => 'Combined';

  /// The first of the two combined variants.
  final TestVariant<TFirstValue> firstVariant;

  /// The second of the two combined variants.
  final TestVariant<TSecondValue> secondVariant;

  /// The pair of values of the running test, or null out of a test.
  CombinedValues<TFirstValue?, TSecondValue?>? get currentValue =>
      _currentValue;
  CombinedValues<TFirstValue?, TSecondValue?>? _currentValue;

  /// The value of [firstVariant] in the running test, or null out of a
  /// test.
  TFirstValue? get currentFirstValue => currentValue?.firstValue;

  /// The value of [secondVariant] in the running test, or null out of a
  /// test.
  TSecondValue? get currentSecondValue => currentValue?.secondValue;

  @override
  late Set<CombinedValues<TFirstValue?, TSecondValue?>> values = _buildValues();

  Set<CombinedValues<TFirstValue?, TSecondValue?>> _buildValues() {
    final firstValues = firstVariant.values;
    final secondValues = secondVariant.values;

    final combinedValues = <CombinedValues<TFirstValue?, TSecondValue?>>{};

    if (firstValues.isEmpty) {
      for (final secondValue in secondValues) {
        combinedValues.add(CombinedValues(null, secondValue));
      }
    }

    if (secondValues.isEmpty) {
      for (final firstValue in firstValues) {
        combinedValues.add(CombinedValues(firstValue, null));
      }
    }

    for (final firstValue in firstValues) {
      for (final secondValue in secondValues) {
        combinedValues.add(CombinedValues(firstValue, secondValue));
      }
    }

    return combinedValues;
  }

  @override
  String describeValue(CombinedValues<TFirstValue?, TSecondValue?> value) {
    final firstValue = value.firstValue;
    final secondValue = value.secondValue;

    final hasValidFirstVariant =
        firstVariant.values.isNotEmpty && firstValue != null;
    final hasValidSecondVariant =
        secondVariant.values.isNotEmpty && secondValue != null;
    final hasValidBothVariants = hasValidFirstVariant && hasValidSecondVariant;

    final showFirstVariantName =
        hasValidBothVariants &&
        !firstVariant.toString().startsWith(combinedString);
    final showSecondVariantName =
        hasValidBothVariants &&
        !secondVariant.toString().startsWith(combinedString);

    final firstValueDescription = hasValidFirstVariant
        ? '${showFirstVariantName ? '$firstVariant : ' : ''}'
              '${firstVariant.describeValue(firstValue)}'
        : null;
    final secondValueDescription = hasValidSecondVariant
        ? '${showSecondVariantName ? '$secondVariant : ' : ''}'
              '${secondVariant.describeValue(secondValue)}'
        : null;

    return '${firstValueDescription ?? ''}${hasValidBothVariants ? ', ' : ''}'
        '${secondValueDescription ?? ' '}';
  }

  @override
  Future<CombinedValues<Object?, Object?>> setUp(
    CombinedValues<TFirstValue?, TSecondValue?> value,
  ) async {
    _currentValue = value;

    final firstValue = value.firstValue;
    final secondValue = value.secondValue;

    Object? firstSetUpMemento;
    Object? secondSetUpMemento;

    await Future.wait([
      if (firstValue != null)
        firstVariant
            .setUp(firstValue)
            .then((memento) => firstSetUpMemento = memento),
      if (secondValue != null)
        secondVariant
            .setUp(secondValue)
            .then((memento) => secondSetUpMemento = memento),
    ]);

    return CombinedValues(firstSetUpMemento, secondSetUpMemento);
  }

  @override
  Future<void> tearDown(
    CombinedValues<TFirstValue?, TSecondValue?> value,
    CombinedValues<Object?, Object?> memento,
  ) async {
    final firstValue = value.firstValue;
    final secondValue = value.secondValue;

    await Future.wait([
      if (firstValue != null)
        firstVariant.tearDown(firstValue, memento.firstValue),
      if (secondValue != null)
        secondVariant.tearDown(secondValue, memento.secondValue),
    ]);

    _currentValue = null;
  }

  @override
  String toString() => '$combinedString : $firstVariant and $secondVariant';
}
