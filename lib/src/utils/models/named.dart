import 'package:equatable/equatable.dart';

/// A value with a name, which describes it in the name of a test.
class Named<T> extends Equatable {
  /// Creates a named value.
  const new(this.name, this.value);

  /// The name describing the [value].
  final String name;

  /// The value that is named.
  final T value;

  @override
  List<Object?> get props => [name, value];
}

/// The naming of any object.
extension NamedExtension<T> on T {
  /// Returns this object with the given [name].
  ///
  /// ```dart
  /// final namedThemeMode = ThemeMode.dark.named('dark');
  /// ```
  Named<T> named(String name) => Named<T>(name, this);
}
