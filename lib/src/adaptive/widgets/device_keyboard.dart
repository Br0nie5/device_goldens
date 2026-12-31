import 'package:device_goldens/device_goldens.dart';
import 'package:device_goldens/src/fonts_loader.dart';
import 'package:flutter/widgets.dart';

/// The virtual keyboard of a device, following the [settings] of its user.
///
/// Its keys are neither [Text] nor [Icon] widgets, and have no semantics, so
/// that the finders of a test only find what the tested widget shows.
class DeviceKeyboard extends StatelessWidget {
  /// Creates the widget drawing [keyboard].
  const new({super.key, required this.keyboard, required this.settings});

  /// The keyboard to draw.
  final KeyboardData keyboard;

  /// The brightness, the layout and the labels of the keyboard.
  final KeyboardSettings settings;

  @override
  Widget build(BuildContext context) {
    final theme = keyboard.themeOf(settings.brightness);

    return ExcludeSemantics(
      child: Container(
        height: keyboard.height,
        color: theme.backgroundColor,
        child: Column(
          children: [
            for (final row in keyboard.buildRows(settings))
              _KeyboardRow(theme: theme, row: row),
          ],
        ),
      ),
    );
  }
}

class _KeyboardRow extends StatelessWidget {
  const new({required this.theme, required this.row});

  final KeyboardThemeData theme;
  final KeyboardRowData row;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: row.padding,
      child: SizedBox(
        height: row.height,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final (keyIndex, key) in row.keys.indexed) ...[
              if (keyIndex > 0) SizedBox(width: key.gapBefore ?? row.gap),
              Expanded(
                flex: key.flex,
                child: _KeyboardKey(
                  style: theme.keyStyleOf(key.role),
                  glyphs: key.glyphs,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _KeyboardKey extends StatelessWidget {
  const new({required this.style, required this.glyphs});

  final KeyboardKeyStyle style;
  final List<KeyboardGlyph> glyphs;

  @override
  Widget build(BuildContext context) {
    final shadowColor = style.shadowColor;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: style.borderRadius,
        boxShadow: [
          if (shadowColor != null)
            BoxShadow(color: shadowColor, offset: const Offset(0, 1)),
        ],
      ),
      child: Stack(
        children: [
          for (final glyph in glyphs)
            Container(
              alignment: glyph.alignment,
              padding: glyph.padding,
              child: _KeyboardGlyph(
                glyph: glyph,
                color: style.foregroundColor.withValues(alpha: glyph.opacity),
              ),
            ),
        ],
      ),
    );
  }
}

class _KeyboardGlyph extends StatelessWidget {
  const new({required this.glyph, required this.color});

  final KeyboardGlyph glyph;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final icon = glyph.icon;

    return RotatedBox(
      quarterTurns: glyph.quarterTurns,
      child: RichText(
        softWrap: false,
        text: icon == null
            ? TextSpan(
                text: glyph.text,
                style: TextStyle(
                  fontFamily: keyboardFontFamily,
                  package: keyboardFontPackage,
                  fontSize: glyph.size,
                  fontWeight: glyph.fontWeight,
                  color: color,
                ),
              )
            : TextSpan(
                text: String.fromCharCode(icon.codePoint),
                style: TextStyle(
                  fontFamily: icon.fontFamily,
                  package: icon.fontPackage,
                  fontSize: glyph.size,
                  height: 1,
                  color: color,
                ),
              ),
      ),
    );
  }
}
