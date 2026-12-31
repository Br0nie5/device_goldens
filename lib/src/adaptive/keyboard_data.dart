import 'package:device_goldens/device_goldens.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

/// What a key of a virtual keyboard is for, which decides its
/// [KeyboardKeyStyle].
enum KeyboardKeyRole {
  /// A key typing a character, or a space.
  character,

  /// A key changing what is typed, such as shift or delete.
  modifier,

  /// The key switching to the digits and the symbols.
  symbols,

  /// The key validating the text.
  action,

  /// A button of the keyboard around its keys, such as the one of the emojis.
  tool,
}

/// The look of the keys of a virtual keyboard sharing a [KeyboardKeyRole].
class KeyboardKeyStyle extends Equatable {
  /// Creates the look of a key.
  const new({
    required this.foregroundColor,
    this.backgroundColor,
    this.shadowColor,
    this.borderRadius = BorderRadius.zero,
  });

  /// The color of the glyphs of the key.
  final Color foregroundColor;

  /// The color of the key, or null when only its glyphs are drawn.
  final Color? backgroundColor;

  /// The color of the line under the key, or null when it has none.
  final Color? shadowColor;

  /// The radius of the corners of the key.
  final BorderRadius borderRadius;

  @override
  List<Object?> get props => [
    foregroundColor,
    backgroundColor,
    shadowColor,
    borderRadius,
  ];
}

/// A text or an icon drawn on a key of a virtual keyboard.
class KeyboardGlyph extends Equatable {
  /// Creates a glyph showing [text].
  const new text(
    String this.text, {
    required this.size,
    this.alignment = Alignment.center,
    this.padding = EdgeInsets.zero,
    this.fontWeight = FontWeight.w400,
    this.opacity = 1,
  }) : icon = null,
       quarterTurns = 0;

  /// Creates a glyph showing [icon].
  const new icon(
    IconData this.icon, {
    required this.size,
    this.alignment = Alignment.center,
    this.padding = EdgeInsets.zero,
    this.quarterTurns = 0,
    this.opacity = 1,
  }) : text = null,
       fontWeight = FontWeight.w400;

  const new _({
    required this.text,
    required this.icon,
    required this.size,
    required this.alignment,
    required this.padding,
    required this.fontWeight,
    required this.quarterTurns,
    required this.opacity,
  });

  /// The text of the glyph, or null when it is an icon.
  final String? text;

  /// The icon of the glyph, or null when it is a text.
  final IconData? icon;

  /// The font size of the text, or the size of the icon, in `dp`.
  final double size;

  /// The position of the glyph on its key.
  final Alignment alignment;

  /// The space kept between the glyph and the sides of its key, in `dp`.
  final EdgeInsets padding;

  /// The weight of the text: [FontWeight.w300] or [FontWeight.w400].
  final FontWeight fontWeight;

  /// The number of clockwise quarter turns the icon is rotated by.
  final int quarterTurns;

  /// The opacity of the glyph, lower for a secondary one.
  final double opacity;

  /// Returns this glyph with its size and its padding multiplied by [scale].
  KeyboardGlyph scale(double scale) => KeyboardGlyph._(
    text: text,
    icon: icon,
    size: size * scale,
    alignment: alignment,
    padding: padding * scale,
    fontWeight: fontWeight,
    quarterTurns: quarterTurns,
    opacity: opacity,
  );

  @override
  List<Object?> get props => [
    text,
    icon,
    size,
    alignment,
    padding,
    fontWeight,
    quarterTurns,
    opacity,
  ];
}

/// A key of a virtual keyboard.
class KeyboardKeyData extends Equatable {
  /// Creates a key.
  const new({
    required this.flex,
    this.role = KeyboardKeyRole.character,
    this.glyphs = const [],
    this.gapBefore,
  });

  /// The width of the key, relative to the other keys of its row.
  final int flex;

  /// What the key is for, which decides its look.
  final KeyboardKeyRole role;

  /// What is drawn on the key.
  final List<KeyboardGlyph> glyphs;

  /// The space between the key and the previous one, in `dp`, or null for the
  /// [KeyboardRowData.gap] of its row.
  final double? gapBefore;

  @override
  List<Object?> get props => [flex, role, glyphs, gapBefore];
}

/// A row of keys of a virtual keyboard.
class KeyboardRowData extends Equatable {
  /// Creates a row of keys.
  const new({
    required this.height,
    required this.keys,
    this.padding = EdgeInsets.zero,
    this.gap = 0,
  });

  /// The height of the keys, in `dp`.
  final double height;

  /// The keys of the row, from left to right.
  final List<KeyboardKeyData> keys;

  /// The space around the row, in `dp`.
  final EdgeInsets padding;

  /// The space between two keys, in `dp`.
  final double gap;

  @override
  List<Object?> get props => [height, keys, padding, gap];
}

/// The colors of a virtual keyboard: its background, and the look of each kind
/// of key.
class KeyboardThemeData extends Equatable {
  /// Creates the colors of a virtual keyboard.
  const new({
    required this.backgroundColor,
    required this.characterKeyStyle,
    required this.modifierKeyStyle,
    required this.symbolsKeyStyle,
    required this.actionKeyStyle,
    required this.toolKeyStyle,
  });

  /// The color behind the keys.
  final Color backgroundColor;

  /// The look of the [KeyboardKeyRole.character] keys.
  final KeyboardKeyStyle characterKeyStyle;

  /// The look of the [KeyboardKeyRole.modifier] keys.
  final KeyboardKeyStyle modifierKeyStyle;

  /// The look of the [KeyboardKeyRole.symbols] keys.
  final KeyboardKeyStyle symbolsKeyStyle;

  /// The look of the [KeyboardKeyRole.action] keys.
  final KeyboardKeyStyle actionKeyStyle;

  /// The look of the [KeyboardKeyRole.tool] keys.
  final KeyboardKeyStyle toolKeyStyle;

  /// Returns the look of the keys of the given [role].
  KeyboardKeyStyle keyStyleOf(KeyboardKeyRole role) => switch (role) {
    KeyboardKeyRole.character => characterKeyStyle,
    KeyboardKeyRole.modifier => modifierKeyStyle,
    KeyboardKeyRole.symbols => symbolsKeyStyle,
    KeyboardKeyRole.action => actionKeyStyle,
    KeyboardKeyRole.tool => toolKeyStyle,
  };

  @override
  List<Object?> get props => [
    backgroundColor,
    characterKeyStyle,
    modifierKeyStyle,
    symbolsKeyStyle,
    actionKeyStyle,
    toolKeyStyle,
  ];
}

/// The virtual keyboard of a device: its keys, and its light and dark themes.
///
/// The keys share the width of the screen, so a keyboard suits devices of
/// different widths.
///
/// ```dart
/// final spaceBarKeyboard = KeyboardData(
///   height: 60,
///   lightTheme: lightKeyboardTheme,
///   darkTheme: darkKeyboardTheme,
///   buildRows: (settings) => [
///     KeyboardRowData(
///       height: 44,
///       padding: const EdgeInsets.all(8),
///       keys: [
///         KeyboardKeyData(
///           flex: 1,
///           glyphs: [KeyboardGlyph.text(settings.labels.space, size: 16)],
///         ),
///       ],
///     ),
///   ],
/// );
/// ```
class KeyboardData extends Equatable {
  /// Creates the virtual keyboard of a device.
  const new({
    required this.height,
    required this.lightTheme,
    required this.darkTheme,
    required this.buildRows,
  });

  /// The height the keyboard takes at the bottom of the screen, in `dp`.
  final double height;

  /// The colors of the keyboard when it is light.
  final KeyboardThemeData lightTheme;

  /// The colors of the keyboard when it is dark.
  final KeyboardThemeData darkTheme;

  /// Returns the rows of keys, from top to bottom, with the layout and the
  /// labels of the given settings.
  final List<KeyboardRowData> Function(KeyboardSettings settings) buildRows;

  /// Returns the colors of the keyboard for the given [brightness].
  KeyboardThemeData themeOf(Brightness brightness) => switch (brightness) {
    Brightness.light => lightTheme,
    Brightness.dark => darkTheme,
  };

  @override
  List<Object?> get props => [height, lightTheme, darkTheme, buildRows];
}
