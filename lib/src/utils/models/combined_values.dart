import 'package:equatable/equatable.dart';

/// A pair of values, one for each of the two variants of a
/// `CombinedVariants`.
class CombinedValues<TFirstValue, TSecondValue> extends Equatable {
  /// Creates a pair of values.
  const new(this.firstValue, this.secondValue);

  /// The value of the first variant.
  final TFirstValue firstValue;

  /// The value of the second variant.
  final TSecondValue secondValue;

  @override
  List<Object?> get props => [firstValue, secondValue];
}
