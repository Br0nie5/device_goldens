import 'package:device_goldens/device_goldens.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// The camera punch hole of the screen of a device, in `dp`.
class PunchHoleData extends Equatable {
  /// Creates a punch hole.
  const new(this.offset, this.size);

  /// The offset of the punch hole from the top left corner of the screen.
  final Offset offset;

  /// The width and the height of the punch hole.
  final double size;

  @override
  List<Object?> get props => [offset, size];
}

/// The gesture indicator the system draws at the bottom of the screen of a
/// device, in `dp`.
class HomeIndicatorData extends Equatable {
  /// Creates a home indicator.
  const new(this.bottom, this.size);

  /// The distance between the indicator and the bottom of the screen.
  final double bottom;

  /// The size of the indicator.
  final Size size;

  @override
  List<Object?> get props => [bottom, size];
}

/// What a device changes in the way a screen is drawn: its size, its pixel
/// density, its platform and what it draws over the screen.
///
/// Its values follow the window of the test: they are the ones of the upright
/// device, until `tester.rotateScreen` turns it.
///
/// ```dart
/// iPhone13.orientation; // Orientation.portrait
///
/// tester.rotateScreen(iPhone13);
///
/// iPhone13.orientation; // Orientation.landscape
/// ```
class WindowConfigData extends Equatable {
  /// Creates the configuration of a device.
  ///
  /// The parameters describe the device upright, the way it is held the most:
  /// a phone in portrait, a computer in landscape. The `rotated` ones are what
  /// changes once it is turned, and are the same as upright when they are not
  /// given.
  ///
  /// The `safeAreaPadding` is what the hardware and the system take of the
  /// screen, in `dp`.
  const new(
    this.name, {
    required Size size,
    required this.pixelDensity,
    required this.targetPlatform,
    required BorderRadius borderRadius,
    required EdgeInsets safeAreaPadding,
    EdgeInsets? rotatedSafeAreaPadding,
    KeyboardData? keyboard,
    KeyboardData? rotatedKeyboard,
    this.notchSize,
    this.punchHole,
    HomeIndicatorData? homeIndicator,
    HomeIndicatorData? rotatedHomeIndicator,
  }) : uprightSize = size,
       _uprightBorderRadius = borderRadius,
       _uprightSafeAreaPadding = safeAreaPadding,
       _rotatedSafeAreaPadding = rotatedSafeAreaPadding ?? safeAreaPadding,
       _uprightKeyboard = keyboard,
       _rotatedKeyboard = rotatedKeyboard ?? keyboard,
       _uprightHomeIndicator = homeIndicator,
       _rotatedHomeIndicator = rotatedHomeIndicator ?? homeIndicator;

  final BorderRadius _uprightBorderRadius;
  final EdgeInsets _uprightSafeAreaPadding;
  final EdgeInsets _rotatedSafeAreaPadding;
  final KeyboardData? _uprightKeyboard;
  final KeyboardData? _rotatedKeyboard;
  final HomeIndicatorData? _uprightHomeIndicator;
  final HomeIndicatorData? _rotatedHomeIndicator;

  /// The name of the device, used in the names of the tests and of the
  /// golden files.
  final String name;

  /// The size of the screen of the upright device, in `dp`.
  final Size uprightSize;

  /// The number of physical pixels per `dp` of the device.
  ///
  /// On iOS, it is the `@2x` or the `@3x` of the device.
  final double pixelDensity;

  /// The size of the notch at the top of the screen of the upright device, in
  /// `dp`, or null when it has none.
  final Size? notchSize;

  /// The camera punch hole of the screen of the upright device, or null when it
  /// has none.
  final PunchHoleData? punchHole;

  /// The platform of the device.
  final TargetPlatform targetPlatform;

  /// Whether the device is turned, its top being on the left.
  ///
  /// It is when the window of the test has the size of the turned device, and
  /// never is outside a widget test.
  bool get isRotated {
    if (BindingBase.debugBindingType() == null) {
      return false;
    }

    final window = WidgetsBinding.instance.platformDispatcher.implicitView;
    final uprightPhysicalSize = uprightSize * pixelDensity;

    return window?.physicalSize == uprightPhysicalSize.flipped &&
        window?.physicalSize != uprightPhysicalSize;
  }

  /// The way the device is held.
  Orientation get orientation =>
      size.width > size.height ? Orientation.landscape : Orientation.portrait;

  /// The size of the screen of the device, in `dp`.
  Size get size => isRotated ? uprightSize.flipped : uprightSize;

  /// The size of the screen of the device, in physical pixels.
  Size get physicalSize => size * pixelDensity;

  /// The radius of the rounded corners of the screen of the device.
  BorderRadius get borderRadius => isRotated
      ? BorderRadius.only(
          topLeft: _uprightBorderRadius.topRight,
          bottomLeft: _uprightBorderRadius.topLeft,
          bottomRight: _uprightBorderRadius.bottomLeft,
          topRight: _uprightBorderRadius.bottomRight,
        )
      : _uprightBorderRadius;

  /// What the hardware and the system take of the screen, in `dp`.
  EdgeInsets get safeAreaPadding =>
      isRotated ? _rotatedSafeAreaPadding : _uprightSafeAreaPadding;

  /// The virtual keyboard of the device, or null when it has none.
  KeyboardData? get keyboard => isRotated ? _rotatedKeyboard : _uprightKeyboard;

  /// The gesture indicator at the bottom of the screen, or null when the
  /// device has none.
  HomeIndicatorData? get homeIndicator =>
      isRotated ? _rotatedHomeIndicator : _uprightHomeIndicator;

  /// What the open keyboard takes of the screen, in physical pixels.
  FakeViewPadding get viewInsets =>
      ViewPaddingImpl(bottom: keyboard?.height ?? 0) * pixelDensity;

  /// What the hardware and the system take of the screen, such as a notch,
  /// in physical pixels.
  FakeViewPadding get padding =>
      ViewPaddingImpl(
        bottom: safeAreaPadding.bottom,
        top: safeAreaPadding.top,
        left: safeAreaPadding.left,
        right: safeAreaPadding.right,
      ) *
      pixelDensity;

  @override
  List<Object?> get props => [
    name,
    uprightSize,
    pixelDensity,
    targetPlatform,
    notchSize,
    punchHole,
    _uprightBorderRadius,
    _uprightSafeAreaPadding,
    _rotatedSafeAreaPadding,
    _uprightKeyboard,
    _rotatedKeyboard,
    _uprightHomeIndicator,
    _rotatedHomeIndicator,
  ];
}

/// A [FakeViewPadding] that can be multiplied by a pixel density.
class ViewPaddingImpl implements FakeViewPadding {
  /// Creates a view padding, with zero on the sides that are not given.
  const new({this.bottom = 0, this.top = 0, this.left = 0, this.right = 0});

  /// A view padding with zero on every side.
  static const ViewPaddingImpl zero = ViewPaddingImpl();

  @override
  final double bottom;

  @override
  final double top;

  @override
  final double left;

  @override
  final double right;

  /// Returns this view padding with every side multiplied by [operand].
  ViewPaddingImpl operator *(double operand) => ViewPaddingImpl(
    bottom: bottom * operand,
    top: top * operand,
    left: left * operand,
    right: right * operand,
  );
}
