import 'package:collection/collection.dart';
import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';

/// A [ValueVariant] described by names in the names of the tests: its own,
/// and the one of each of its values.
///
/// ```dart
/// final themeModeVariant = NamedValueVariant({
///   ThemeMode.light.named('light'),
///   ThemeMode.dark.named('dark'),
/// }, name: 'ThemeMode');
///
/// testWidgets('should render', (tester) async {
///   final themeMode = themeModeVariant.currentValue!.value;
/// }, variant: themeModeVariant);
/// ```
class NamedValueVariant<T> extends ValueVariant<Named<T>> {
  /// Creates a variant of named values.
  ///
  /// The `additionalSetUp` is called with the value of a test before it runs.
  /// The `additionalTearDown` is called after it ran, with its value and what
  /// its set up returned.
  new(
    super.values, {
    this.name,
    this._additionalSetUp,
    this._additionalTearDown,
  });

  /// The name describing the variant, if any.
  final String? name;

  // Reading a field whose type takes T as a parameter throws when the
  // variant is seen as a NamedValueVariant of a supertype of T. This field is
  // private, and only read through `this`, where T is the exact type.
  // ignore: unsafe_variance
  final Future<void> Function(Named<T> value)? _additionalSetUp;

  // Safe for the same reason as _additionalSetUp: private, and only read
  // through `this`.
  // ignore: unsafe_variance
  final Future<void> Function(Named<T> value, Named<T> memento)?
  _additionalTearDown;

  @override
  String describeValue(Named<T> value) => value.name;

  @override
  String toString() {
    return name ?? super.toString();
  }

  @override
  Future<Named<T>> setUp(Named<T> value) async {
    final additionalSetUp = _additionalSetUp;

    late Named<T> returnSetupLateValue;

    await Future.wait([
      super.setUp(value).then((memento) => returnSetupLateValue = memento),
      if (additionalSetUp != null) additionalSetUp(value),
    ]);

    return returnSetupLateValue;
  }

  @override
  Future<void> tearDown(Named<T> value, Named<T> memento) async {
    final additionalTearDown = _additionalTearDown;

    await Future.wait([
      super.tearDown(value, memento),
      if (additionalTearDown != null) additionalTearDown(value, memento),
    ]);
  }
}

/// The conversion of any [TestVariant] into a [NamedValueVariant].
extension ToNamedValueVariant<T> on TestVariant<T> {
  /// Returns a [NamedValueVariant] of the values of this variant, named
  /// `value 0`, `value 1` and so on, and described by [name].
  ///
  /// The set up and the tear down of this variant still run.
  NamedValueVariant<T> toNamedValueVariant({String? name}) {
    final setUp = this.setUp;
    final tearDown = this.tearDown;

    return NamedValueVariant(
      values
          .mapIndexed(
            (valueIndex, variantValue) =>
                variantValue.named('value $valueIndex'),
          )
          .toSet(),
      name: name,
      additionalSetUp: (namedValue) => setUp(namedValue.value),
      additionalTearDown: (namedValue, namedMemento) =>
          tearDown(namedValue.value, namedMemento.value),
    );
  }
}
