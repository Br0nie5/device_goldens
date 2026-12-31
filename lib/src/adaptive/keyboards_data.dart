import 'package:device_goldens/device_goldens.dart';
import 'package:material_ui/material_ui.dart';

/// The [KeyboardData] of the keyboard of an iPhone 8.
final KeyboardData iPhone8Keyboard = _buildIosKeyboard(
  height: 218,
  lightBackgroundColor: const Color(0xFFCED1DA),
  keyRadius: 5,
  buildRows: _buildIPhone8Rows,
);

/// The [KeyboardData] of the keyboard of an iPhone 8 in landscape.
final KeyboardData iPhone8LandscapeKeyboard = _buildIosKeyboard(
  height: 162,
  lightBackgroundColor: const Color(0xFFCED1DA),
  keyRadius: 5,
  buildRows: _buildIPhone8LandscapeRows,
);

/// The [KeyboardData] of the keyboard of an iPhone 13.
final KeyboardData iPhone13Keyboard = _buildIosKeyboard(
  height: 302,
  lightBackgroundColor: const Color(0xFFCED1DA),
  keyRadius: 5,
  buildRows: _buildIPhone13Rows,
);

/// The [KeyboardData] of the keyboard of an iPhone 13 in landscape.
final KeyboardData iPhone13LandscapeKeyboard = _buildIosKeyboard(
  height: 171,
  lightBackgroundColor: const Color(0xFFCED1DA),
  keyRadius: 5,
  buildRows: _buildIPhone13LandscapeRows,
);

/// The [KeyboardData] of the keyboard of a 12.9" iPad Pro.
final KeyboardData iPadProKeyboard = _buildIosKeyboard(
  height: 420,
  lightBackgroundColor: const Color(0xFFD8DBE0),
  keyRadius: 8,
  buildRows: _buildIPadProRows,
);

/// The [KeyboardData] of the keyboard of a 12.9" iPad Pro in portrait.
final KeyboardData iPadProPortraitKeyboard = _buildIosKeyboard(
  height: 328,
  lightBackgroundColor: const Color(0xFFD8DBE0),
  keyRadius: 6,
  buildRows: _buildIPadProPortraitRows,
);

/// The [KeyboardData] of the keyboard of a 6th generation iPad mini.
final KeyboardData iPadMiniKeyboard = _buildIosKeyboard(
  height: 340,
  lightBackgroundColor: const Color(0xFFD8DBE0),
  keyRadius: 6,
  buildRows: _buildIPadMiniRows,
);

/// The [KeyboardData] of the keyboard of a 6th generation iPad mini in
/// landscape.
final KeyboardData iPadMiniLandscapeKeyboard = _buildIosKeyboard(
  height: 428,
  lightBackgroundColor: const Color(0xFFD8DBE0),
  keyRadius: 8,
  buildRows: _buildIPadMiniLandscapeRows,
);

/// The [KeyboardData] of the keyboard of a Google Pixel 5.
final KeyboardData pixel5Keyboard = KeyboardData(
  height: 297,
  lightTheme: _pixelLightTheme,
  darkTheme: _pixelDarkTheme,
  buildRows: _buildPixel5Rows,
);

/// The [KeyboardData] of the keyboard of a Google Pixel 5 in landscape.
final KeyboardData pixel5LandscapeKeyboard = KeyboardData(
  height: 222,
  lightTheme: _pixelLightTheme,
  darkTheme: _pixelDarkTheme,
  buildRows: _buildPixel5LandscapeRows,
);

/// The [KeyboardData] of the keyboard of a Google Pixel Tablet.
final KeyboardData pixelTabletKeyboard = KeyboardData(
  height: 444,
  lightTheme: _pixelLightTheme,
  darkTheme: _pixelDarkTheme,
  buildRows: _buildPixelTabletRows,
);

/// The [KeyboardData] of the keyboard of a Google Pixel Tablet in portrait.
final KeyboardData pixelTabletPortraitKeyboard = KeyboardData(
  height: 444,
  lightTheme: _pixelLightTheme,
  darkTheme: _pixelDarkTheme,
  buildRows: _buildPixelTabletPortraitRows,
);

final KeyboardThemeData _pixelLightTheme = _buildPixelTheme(
  backgroundColor: const Color(0xFFF2F0F5),
  foregroundColor: const Color(0xFF1B1A1F),
  characterKeyColor: Colors.white,
  modifierKeyColor: const Color(0xFFDFE1FA),
  symbolsKeyColor: const Color(0xFFC3C4DE),
  toolForegroundColor: const Color(0xFF2F2F2F),
);

final KeyboardThemeData _pixelDarkTheme = _buildPixelTheme(
  backgroundColor: const Color(0xFF1B1B1F),
  foregroundColor: const Color(0xFFE4E1E6),
  characterKeyColor: const Color(0xFF303036),
  modifierKeyColor: const Color(0xFF434659),
  symbolsKeyColor: const Color(0xFF5B5D72),
  toolForegroundColor: const Color(0xFFC7C5D0),
);

List<KeyboardRowData> _buildIPhone8Rows(KeyboardSettings settings) => [
  ..._buildIPhoneLettersRows(
    settings.layout,
    topPadding: 8,
    keyHeight: 43,
    letterSize: 25,
  ),
  _buildIPhoneSpaceBarRow(settings.labels, topPadding: 13, keyHeight: 43),
];

List<KeyboardRowData> _buildIPhone8LandscapeRows(KeyboardSettings settings) => [
  ..._buildIPhoneLettersRows(
    settings.layout,
    topPadding: 6,
    rowGap: 7,
    keyHeight: 32,
    letterSize: 23,
    homeRowIndent: 38,
  ),
  _buildIPhoneSpaceBarRow(settings.labels, topPadding: 7, keyHeight: 32),
];

List<KeyboardRowData> _buildIPhone13LandscapeRows(KeyboardSettings settings) {
  const double sideInset = 59;

  return [
    ..._buildIPhoneLettersRows(
      settings.layout,
      topPadding: 5,
      rowGap: 7,
      keyHeight: 30,
      letterSize: 23,
      homeRowIndent: 41,
      sideInset: sideInset,
    ),
    _buildIPhoneSpaceBarRow(
      settings.labels,
      topPadding: 7,
      keyHeight: 30,
      sideInset: sideInset,
    ),
  ];
}

/// Returns the row of the space bar of an iPhone, when it also holds the emojis
/// and the microphone.
KeyboardRowData _buildIPhoneSpaceBarRow(
  KeyboardLabels labels, {
  required double topPadding,
  required double keyHeight,
  double sideInset = 0,
}) => KeyboardRowData(
  height: keyHeight,
  padding: EdgeInsets.only(
    left: sideInset + 3,
    top: topPadding,
    right: sideInset + 3,
  ),
  gap: 7,
  keys: [
    const KeyboardKeyData(
      flex: 40,
      role: KeyboardKeyRole.symbols,
      glyphs: [KeyboardGlyph.text('123', size: 16)],
    ),
    const KeyboardKeyData(
      flex: 40,
      role: KeyboardKeyRole.modifier,
      glyphs: [KeyboardGlyph.icon(Icons.emoji_emotions_outlined, size: 24)],
    ),
    const KeyboardKeyData(
      flex: 31,
      role: KeyboardKeyRole.modifier,
      glyphs: [KeyboardGlyph.icon(Icons.mic_none, size: 24)],
    ),
    KeyboardKeyData(
      flex: 143,
      glyphs: [KeyboardGlyph.text(labels.space, size: 16)],
    ),
    KeyboardKeyData(
      flex: 87,
      role: KeyboardKeyRole.action,
      glyphs: [KeyboardGlyph.text(labels.enter, size: 16)],
    ),
  ],
);

List<KeyboardRowData> _buildIPhone13Rows(KeyboardSettings settings) => [
  ..._buildIPhoneLettersRows(
    settings.layout,
    topPadding: 7,
    keyHeight: 45,
    letterSize: 26,
  ),
  KeyboardRowData(
    height: 45,
    padding: const EdgeInsets.only(left: 3, top: 13, right: 3),
    gap: 7,
    keys: [
      const KeyboardKeyData(
        flex: 87,
        role: KeyboardKeyRole.symbols,
        glyphs: [KeyboardGlyph.text('123', size: 17)],
      ),
      KeyboardKeyData(
        flex: 182,
        glyphs: [KeyboardGlyph.text(settings.labels.space, size: 17)],
      ),
      KeyboardKeyData(
        flex: 87,
        role: KeyboardKeyRole.action,
        glyphs: [KeyboardGlyph.text(settings.labels.enter, size: 17)],
      ),
    ],
  ),
  const KeyboardRowData(
    height: 32,
    padding: EdgeInsets.only(top: 25),
    keys: [
      KeyboardKeyData(
        flex: 81,
        role: KeyboardKeyRole.tool,
        glyphs: [KeyboardGlyph.icon(Icons.emoji_emotions_outlined, size: 32)],
      ),
      KeyboardKeyData(flex: 227, role: KeyboardKeyRole.tool),
      KeyboardKeyData(
        flex: 82,
        role: KeyboardKeyRole.tool,
        glyphs: [KeyboardGlyph.icon(Icons.mic_none, size: 32)],
      ),
    ],
  ),
];

List<KeyboardRowData> _buildIPadProRows(KeyboardSettings settings) {
  final [digitsRow, topRow, homeRow, bottomRow] = _getIPadCharactersRows(
    settings.layout,
  );

  return [
    _buildIPadToolbarRow(
      padding: const EdgeInsets.only(left: 11, top: 12, right: 11),
      emptyFlex: 1209,
    ),
    KeyboardRowData(
      height: 60,
      padding: const EdgeInsets.only(left: 11, top: 20, right: 12),
      gap: 7,
      keys: [
        for (final characters in digitsRow)
          _buildIPadCharacterKey(characters, flex: 86),
        KeyboardKeyData(
          flex: 134,
          role: KeyboardKeyRole.modifier,
          glyphs: [
            KeyboardGlyph.text(
              settings.labels.delete,
              size: 20,
              alignment: const Alignment(1, 0.4),
              padding: _iPadLabelPadding,
            ),
          ],
        ),
      ],
    ),
    KeyboardRowData(
      height: 62,
      padding: const EdgeInsets.only(left: 11, top: 6, right: 11),
      gap: 8,
      keys: [
        KeyboardKeyData(
          flex: 105,
          role: KeyboardKeyRole.modifier,
          glyphs: [
            KeyboardGlyph.text(
              settings.labels.tab,
              size: 17,
              alignment: const Alignment(-1, 0.6),
              padding: _iPadLabelPadding,
            ),
          ],
        ),
        for (final characters in topRow)
          _buildIPadCharacterKey(characters, flex: 87),
      ],
    ),
    KeyboardRowData(
      height: 62,
      padding: const EdgeInsets.only(left: 11, top: 6, right: 11),
      gap: 8,
      keys: [
        KeyboardKeyData(
          flex: 118,
          role: KeyboardKeyRole.modifier,
          glyphs: [
            KeyboardGlyph.text(
              settings.labels.capsLock,
              size: 17,
              alignment: const Alignment(-1, 0.6),
              padding: _iPadLabelPadding,
            ),
          ],
        ),
        for (final characters in homeRow)
          _buildIPadCharacterKey(characters, flex: 92),
        KeyboardKeyData(
          flex: 119,
          role: KeyboardKeyRole.action,
          glyphs: [
            KeyboardGlyph.text(
              settings.labels.enter,
              size: 17,
              alignment: const Alignment(1, 0.6),
              padding: _iPadLabelPadding,
            ),
          ],
        ),
      ],
    ),
    KeyboardRowData(
      height: 62,
      padding: const EdgeInsets.only(left: 11, top: 6, right: 11),
      gap: 8,
      keys: [
        KeyboardKeyData(
          flex: 154,
          glyphs: [
            KeyboardGlyph.text(
              settings.labels.shift,
              size: 17,
              alignment: const Alignment(-1, 0.6),
              padding: _iPadLabelPadding,
            ),
          ],
        ),
        for (final characters in bottomRow)
          _buildIPadCharacterKey(characters, flex: 95),
        KeyboardKeyData(
          flex: 154,
          glyphs: [
            KeyboardGlyph.text(
              settings.labels.shift,
              size: 17,
              alignment: const Alignment(1, 0.6),
              padding: _iPadLabelPadding,
            ),
          ],
        ),
      ],
    ),
    const KeyboardRowData(
      height: 56,
      padding: EdgeInsets.only(left: 11, top: 8, right: 11),
      gap: 13,
      keys: [
        KeyboardKeyData(
          flex: 61,
          role: KeyboardKeyRole.symbols,
          glyphs: [KeyboardGlyph.text('.?123', size: 16)],
        ),
        KeyboardKeyData(
          flex: 61,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.icon(Icons.emoji_emotions_outlined, size: 24)],
        ),
        KeyboardKeyData(flex: 1028),
        KeyboardKeyData(
          flex: 82,
          role: KeyboardKeyRole.symbols,
          glyphs: [KeyboardGlyph.text('.?123', size: 16)],
        ),
        KeyboardKeyData(
          flex: 60,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.icon(Icons.keyboard_hide_outlined, size: 32)],
        ),
      ],
    ),
  ];
}

/// Returns the rows of an iPad in portrait: the ones in landscape, made
/// smaller.
List<KeyboardRowData> _buildIPadProPortraitRows(KeyboardSettings settings) => [
  for (final row in _buildIPadProRows(settings)) _scaleRow(row, 0.78),
];

/// Returns the row of buttons above the keys of an iPad.
///
/// The [emptyFlex] is the flex of the space after the buttons, which are 45
/// wide each.
KeyboardRowData _buildIPadToolbarRow({
  required EdgeInsets padding,
  required int emptyFlex,
}) => KeyboardRowData(
  height: 30,
  padding: padding,
  keys: [
    const KeyboardKeyData(
      flex: 45,
      role: KeyboardKeyRole.tool,
      glyphs: [KeyboardGlyph.icon(Icons.undo, size: 26)],
    ),
    const KeyboardKeyData(
      flex: 45,
      role: KeyboardKeyRole.tool,
      glyphs: [KeyboardGlyph.icon(Icons.redo, size: 26)],
    ),
    const KeyboardKeyData(
      flex: 45,
      role: KeyboardKeyRole.tool,
      glyphs: [KeyboardGlyph.icon(Icons.content_paste, size: 24)],
    ),
    KeyboardKeyData(flex: emptyFlex, role: KeyboardKeyRole.tool),
  ],
);

List<KeyboardRowData> _buildIPadMiniRows(KeyboardSettings settings) =>
    _buildCompactIPadRows(
      settings,
      toolbarEmptyFlex: 575,
      lettersTopPadding: 22,
      rowGap: 9,
      keyHeight: 55.5,
      sidePadding: 6,
      gap: 12,
      homeRowIndent: 26,
      letterSize: 23,
      labelSize: 17,
    );

List<KeyboardRowData> _buildIPadMiniLandscapeRows(KeyboardSettings settings) =>
    _buildCompactIPadRows(
      settings,
      toolbarEmptyFlex: 964,
      lettersTopPadding: 25,
      rowGap: 11,
      keyHeight: 75,
      sidePadding: 7,
      gap: 14,
      homeRowIndent: 40,
      letterSize: 27,
      labelSize: 20,
    );

/// Returns the rows of the keyboard of a small iPad, which has neither a row
/// of digits nor the tab and caps lock keys.
///
/// The keys are as wide as their flex, 100 being the width of a letter. The
/// [homeRowIndent] is the space added before the second row, halved when it has
/// as many letters as the first one.
List<KeyboardRowData> _buildCompactIPadRows(
  KeyboardSettings settings, {
  required int toolbarEmptyFlex,
  required double lettersTopPadding,
  required double rowGap,
  required double keyHeight,
  required double sidePadding,
  required double gap,
  required double homeRowIndent,
  required double letterSize,
  required double labelSize,
}) {
  final [topRow, homeRow, bottomRow] = settings.layout.lettersRows;
  final (
    secondaryCharactersRows: [
      topSecondaryCharacters,
      homeSecondaryCharacters,
      bottomSecondaryCharacters,
    ],
    :punctuationKeys,
    :deleteFlex,
    :enterFlex,
    :leftShiftFlex,
    :rightShiftFlex,
  ) = _getCompactIPadKeys(
    settings.layout,
  );
  final rowPadding = EdgeInsets.only(
    left: sidePadding,
    top: rowGap,
    right: sidePadding,
  );
  const shiftGlyph = KeyboardGlyph.icon(
    Icons.forward_outlined,
    size: 30,
    quarterTurns: _upwards,
  );
  final symbolsGlyph = KeyboardGlyph.text('123', size: labelSize);

  return [
    _buildIPadToolbarRow(
      padding: const EdgeInsets.only(left: 17, top: 11, right: 17),
      emptyFlex: toolbarEmptyFlex,
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding.copyWith(top: lettersTopPadding),
      gap: gap,
      keys: [
        ..._buildCompactIPadLetterKeys(
          topRow,
          secondaryCharacters: topSecondaryCharacters,
          size: letterSize,
        ),
        KeyboardKeyData(
          flex: deleteFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [
            KeyboardGlyph.icon(Icons.backspace_outlined, size: 25),
          ],
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding.copyWith(
        left:
            sidePadding +
            (homeRow.length == topRow.length
                ? homeRowIndent / 2
                : homeRowIndent),
      ),
      gap: gap,
      keys: [
        ..._buildCompactIPadLetterKeys(
          homeRow,
          secondaryCharacters: homeSecondaryCharacters,
          size: letterSize,
        ),
        KeyboardKeyData(
          flex: enterFlex,
          role: KeyboardKeyRole.action,
          glyphs: [KeyboardGlyph.text(settings.labels.enter, size: labelSize)],
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding,
      gap: gap,
      keys: [
        KeyboardKeyData(
          flex: leftShiftFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [shiftGlyph],
        ),
        ..._buildCompactIPadLetterKeys(
          bottomRow,
          secondaryCharacters: bottomSecondaryCharacters,
          size: letterSize,
        ),
        for (final characters in punctuationKeys)
          _buildIPadCharacterKey(characters, flex: 100),
        KeyboardKeyData(
          flex: rightShiftFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [shiftGlyph],
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding,
      gap: gap,
      keys: [
        const KeyboardKeyData(
          flex: 100,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.icon(Icons.emoji_emotions_outlined, size: 26)],
        ),
        KeyboardKeyData(
          flex: 100,
          role: KeyboardKeyRole.symbols,
          glyphs: [symbolsGlyph],
        ),
        const KeyboardKeyData(
          flex: 100,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.icon(Icons.mic_none, size: 28)],
        ),
        const KeyboardKeyData(flex: 560),
        KeyboardKeyData(
          flex: 160,
          role: KeyboardKeyRole.symbols,
          glyphs: [symbolsGlyph],
        ),
        const KeyboardKeyData(
          flex: 160,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.icon(Icons.keyboard_hide_outlined, size: 30)],
        ),
      ],
    ),
  ];
}

/// Returns what the keyboard of a small iPad adds to the letters of [layout].
///
/// The `secondaryCharactersRows` are the characters written above the letters,
/// one per letter, and the `punctuationKeys` the keys after the third row of
/// letters, each with the character typed with shift first. The flexes are the
/// ones of the keys at the ends of the rows, 100 being the width of a letter.
({
  List<String> secondaryCharactersRows,
  List<String> punctuationKeys,
  int deleteFlex,
  int enterFlex,
  int leftShiftFlex,
  int rightShiftFlex,
})
_getCompactIPadKeys(KeyboardLayout layout) => switch (layout) {
  KeyboardLayout.qwerty => const (
    secondaryCharactersRows: ['1234567890', r'''@#$&*()'"''', '%-+=/;:'],
    punctuationKeys: ['!,', '?.'],
    deleteFlex: 124,
    enterFlex: 195,
    leftShiftFlex: 100,
    rightShiftFlex: 124,
  ),
  KeyboardLayout.azerty => const (
    secondaryCharactersRows: ['1234567890', '@#&"€(!)-*', '%_+=/;:'],
    punctuationKeys: ['?,', "'."],
    deleteFlex: 147,
    enterFlex: 124,
    leftShiftFlex: 106,
    rightShiftFlex: 142,
  ),
};

/// Returns one key per letter of [letters], each with the character of
/// [secondaryCharacters] at the same index above its letter.
List<KeyboardKeyData> _buildCompactIPadLetterKeys(
  String letters, {
  required String secondaryCharacters,
  required double size,
}) => [
  for (final (letterIndex, letter) in letters.characters.indexed)
    KeyboardKeyData(
      flex: 100,
      glyphs: [
        KeyboardGlyph.text(
          letter,
          size: size,
          alignment: const Alignment(0, 0.6),
        ),
        KeyboardGlyph.text(
          secondaryCharacters[letterIndex],
          size: size * 0.6,
          alignment: const Alignment(0, -0.75),
          opacity: 0.4,
        ),
      ],
    ),
];

/// Returns [row] with its height, its spaces and its glyphs multiplied by
/// [scale].
KeyboardRowData _scaleRow(KeyboardRowData row, double scale) => KeyboardRowData(
  height: row.height * scale,
  padding: row.padding * scale,
  gap: row.gap * scale,
  keys: [
    for (final key in row.keys)
      KeyboardKeyData(
        flex: key.flex,
        role: key.role,
        glyphs: [for (final glyph in key.glyphs) glyph.scale(scale)],
      ),
  ],
);

/// Returns the characters of the four rows of character keys of an iPad.
///
/// A key typing two characters has the one typed with shift first.
List<List<String>> _getIPadCharactersRows(KeyboardLayout layout) =>
    switch (layout) {
      KeyboardLayout.qwerty => const [
        [
          '~`',
          '!1',
          '@2',
          '#3',
          r'$4',
          '%5',
          '^6',
          '&7',
          '*8',
          '(9',
          ')0',
          '_-',
          '+=',
        ],
        ['Q', 'W', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P', '{[', '}]', r'|\'],
        ['A', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L', ':;', '“‘'],
        ['Z', 'X', 'C', 'V', 'B', 'N', 'M', '<,', '>.', '?/'],
      ],
      KeyboardLayout.azerty => const [
        [
          '#@',
          '1&',
          '2é',
          '3"',
          "4'",
          '5(',
          '6§',
          '7è',
          '8!',
          '9ç',
          '0à',
          '°)',
          '_-',
        ],
        ['A', 'Z', 'E', 'R', 'T', 'Y', 'U', 'I', 'O', 'P', '¨^', r'*$', '£`'],
        ['Q', 'S', 'D', 'F', 'G', 'H', 'J', 'K', 'L', 'M', '%ù'],
        ['W', 'X', 'C', 'V', 'B', 'N', '?,', '.;', '/:', '+='],
      ],
    };

List<KeyboardRowData> _buildPixel5Rows(KeyboardSettings settings) =>
    _buildPixelRows(
      settings.layout,
      toolbarPadding: 7,
      lettersTopPadding: 14,
      rowGap: 10,
      keyHeight: 41,
      navigationTopPadding: 18,
    );

List<KeyboardRowData> _buildPixel5LandscapeRows(KeyboardSettings settings) =>
    _buildPixelRows(
      settings.layout,
      toolbarPadding: 5,
      lettersTopPadding: 8,
      rowGap: 6,
      keyHeight: 33,
      navigationTopPadding: 1,
      backKeyFlex: 14,
      homeRowIndent: 38,
      sideInset: 37,
    );

/// Returns the rows of the keyboard of a Google Pixel.
///
/// The [backKeyFlex] is the flex making the first button of the toolbar round,
/// [homeRowIndent] the space before the second row of letters when it has
/// fewer letters than the first one, and [sideInset] the one kept on both sides
/// of every row.
List<KeyboardRowData> _buildPixelRows(
  KeyboardLayout layout, {
  required double toolbarPadding,
  required double lettersTopPadding,
  required double rowGap,
  required double keyHeight,
  required double navigationTopPadding,
  int backKeyFlex = 30,
  double homeRowIndent = 22,
  double sideInset = 0,
}) {
  final [topRow, homeRow, bottomRow] = layout.lettersRows;
  final homeRowSidePadding = homeRow.length == topRow.length
      ? 4.0
      : homeRowIndent;

  return [
    KeyboardRowData(
      height: 30,
      padding: EdgeInsets.only(
        left: sideInset + 10,
        top: toolbarPadding,
        right: sideInset + 10,
      ),
      keys: [
        KeyboardKeyData(
          flex: backKeyFlex,
          role: KeyboardKeyRole.action,
          glyphs: const [KeyboardGlyph.icon(Icons.chevron_left, size: 24)],
        ),
        const KeyboardKeyData(
          flex: 50,
          role: KeyboardKeyRole.tool,
          glyphs: [KeyboardGlyph.icon(Icons.g_translate, size: 20)],
          gapBefore: 8,
        ),
        const KeyboardKeyData(
          flex: 50,
          role: KeyboardKeyRole.tool,
          glyphs: [KeyboardGlyph.icon(Icons.settings, size: 21)],
        ),
        const KeyboardKeyData(
          flex: 50,
          role: KeyboardKeyRole.tool,
          glyphs: [KeyboardGlyph.icon(Icons.palette, size: 21)],
        ),
        const KeyboardKeyData(
          flex: 50,
          role: KeyboardKeyRole.tool,
          glyphs: [KeyboardGlyph.icon(Icons.sticky_note_2_outlined, size: 21)],
        ),
        const KeyboardKeyData(
          flex: 14,
          role: KeyboardKeyRole.tool,
          glyphs: [
            KeyboardGlyph.text(
              '|',
              size: 22,
              fontWeight: FontWeight.w300,
              opacity: 0.2,
            ),
          ],
        ),
        const KeyboardKeyData(
          flex: 50,
          role: KeyboardKeyRole.tool,
          glyphs: [KeyboardGlyph.icon(Icons.more_horiz, size: 25)],
          gapBefore: 2,
        ),
        const KeyboardKeyData(
          flex: 20,
          role: KeyboardKeyRole.tool,
          glyphs: [KeyboardGlyph.icon(Icons.mic, size: 24)],
          gapBefore: 16,
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: EdgeInsets.only(
        left: sideInset + 4,
        top: lettersTopPadding,
        right: sideInset + 4,
      ),
      gap: _pixelKeyGap,
      keys: [
        for (final (letterIndex, letter) in topRow.characters.indexed)
          KeyboardKeyData(
            flex: 1,
            glyphs: [
              KeyboardGlyph.text(letter, size: _pixelLetterSize),
              KeyboardGlyph.text(
                '${(letterIndex + 1) % 10}',
                size: 10,
                alignment: const Alignment(0.85, -0.85),
                opacity: 0.8,
              ),
            ],
          ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: EdgeInsets.only(
        left: sideInset + homeRowSidePadding,
        top: rowGap,
        right: sideInset + homeRowSidePadding,
      ),
      gap: _pixelKeyGap,
      keys: _buildLetterKeys(homeRow, size: _pixelLetterSize),
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: EdgeInsets.only(
        left: sideInset + 4,
        top: rowGap,
        right: sideInset + 4,
      ),
      gap: _pixelKeyGap,
      keys: [
        const KeyboardKeyData(
          flex: 49,
          role: KeyboardKeyRole.modifier,
          glyphs: [
            KeyboardGlyph.icon(
              Icons.forward_outlined,
              size: 32,
              quarterTurns: _upwards,
            ),
          ],
        ),
        ..._buildLetterKeys(bottomRow, flex: 31, size: _pixelLetterSize),
        const KeyboardKeyData(
          flex: 49,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.icon(Icons.backspace_outlined, size: 25)],
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight + 1,
      padding: EdgeInsets.only(
        left: sideInset + 4,
        top: rowGap,
        right: sideInset + 4,
      ),
      gap: _pixelKeyGap,
      keys: const [
        KeyboardKeyData(
          flex: 490,
          role: KeyboardKeyRole.symbols,
          glyphs: [KeyboardGlyph.text('?123', size: 15)],
        ),
        KeyboardKeyData(
          flex: 310,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.text('/', size: 17)],
        ),
        KeyboardKeyData(
          flex: 310,
          glyphs: [
            KeyboardGlyph.icon(
              Icons.sentiment_satisfied_alt_outlined,
              size: 25,
            ),
          ],
        ),
        KeyboardKeyData(
          flex: 1383,
          glyphs: [
            KeyboardGlyph.icon(
              Icons.pets,
              size: 14,
              alignment: Alignment(-0.98, -0.9),
            ),
          ],
        ),
        KeyboardKeyData(
          flex: 310,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.text('.', size: 17)],
        ),
        KeyboardKeyData(
          flex: 490,
          role: KeyboardKeyRole.action,
          glyphs: [KeyboardGlyph.icon(Icons.arrow_right_alt, size: 30)],
        ),
      ],
    ),
    KeyboardRowData(
      height: 24,
      padding: EdgeInsets.only(
        left: sideInset,
        top: navigationTopPadding,
        right: sideInset,
      ),
      keys: const [
        KeyboardKeyData(
          flex: 70,
          role: KeyboardKeyRole.tool,
          glyphs: [
            KeyboardGlyph.icon(Icons.expand_more, size: 20, opacity: 0.7),
          ],
        ),
        KeyboardKeyData(flex: 220, role: KeyboardKeyRole.tool),
        KeyboardKeyData(
          flex: 70,
          role: KeyboardKeyRole.tool,
          glyphs: [
            KeyboardGlyph.icon(Icons.keyboard_outlined, size: 18, opacity: 0.7),
          ],
        ),
      ],
    ),
  ];
}

List<KeyboardRowData> _buildPixelTabletRows(KeyboardSettings settings) =>
    _buildPixelTabletKeysRows(
      settings.layout,
      sidePadding: 17,
      gap: 12,
      enterGap: 18,
      letterFlex: 170,
      tabFlex: 203,
      capsLockFlex: 250,
      enterFlex: 338,
      leftShiftFlex: 345,
      rightShiftFlex: 254,
      symbolsFlex: 257,
      spaceFlex: 1233,
      arrowFlex: 162,
      toolbarSidePadding: 59,
      toolFlex: 236,
      toolbarDividerFlex: 184,
    );

List<KeyboardRowData> _buildPixelTabletPortraitRows(
  KeyboardSettings settings,
) => _buildPixelTabletKeysRows(
  settings.layout,
  sidePadding: 13,
  gap: 10,
  enterGap: 14,
  letterFlex: 104,
  tabFlex: 109,
  capsLockFlex: 139,
  enterFlex: 194,
  leftShiftFlex: 199,
  rightShiftFlex: 142,
  symbolsFlex: 151,
  spaceFlex: 781,
  arrowFlex: 91,
  toolbarSidePadding: 34,
  toolFlex: 145,
  toolbarDividerFlex: 102,
);

/// Returns the rows of the keyboard of a Google Pixel Tablet.
///
/// The keys are as wide as their flex, relative to each other. When the second
/// row has as many letters as the first one, the caps lock and the enter keys
/// around it make room for the additional letter.
List<KeyboardRowData> _buildPixelTabletKeysRows(
  KeyboardLayout layout, {
  required double sidePadding,
  required double gap,
  required double enterGap,
  required int letterFlex,
  required int tabFlex,
  required int capsLockFlex,
  required int enterFlex,
  required int leftShiftFlex,
  required int rightShiftFlex,
  required int symbolsFlex,
  required int spaceFlex,
  required int arrowFlex,
  required double toolbarSidePadding,
  required int toolFlex,
  required int toolbarDividerFlex,
}) {
  const double keyHeight = 70;
  const double rowGap = 13;
  const double toolGap = 14;
  final [topRow, homeRow, bottomRow] = layout.lettersRows;
  final additionalLetterHalfFlex = homeRow.length == topRow.length
      ? (letterFlex * 1.13) ~/ 2
      : 0;
  final rowPadding = EdgeInsets.only(
    left: sidePadding,
    top: rowGap,
    right: sidePadding,
  );
  const shiftGlyph = KeyboardGlyph.icon(
    Icons.forward_outlined,
    size: 27,
    quarterTurns: _upwards,
  );
  const toolbarDivider = KeyboardGlyph.text(
    '|',
    size: 26,
    fontWeight: FontWeight.w300,
    opacity: 0.2,
  );

  return [
    KeyboardRowData(
      height: 32,
      padding: EdgeInsets.only(
        left: toolbarSidePadding,
        top: 11,
        right: toolbarSidePadding,
      ),
      keys: [
        const KeyboardKeyData(
          flex: 60,
          role: KeyboardKeyRole.action,
          glyphs: [KeyboardGlyph.icon(Icons.chevron_left, size: 24)],
        ),
        KeyboardKeyData(
          flex: toolbarDividerFlex,
          role: KeyboardKeyRole.tool,
          glyphs: const [toolbarDivider],
        ),
        for (final (toolIndex, toolGlyph) in const [
          KeyboardGlyph.icon(Icons.sticky_note_2_outlined, size: 24),
          KeyboardGlyph.icon(Icons.gif, size: 32),
          KeyboardGlyph.icon(Icons.settings, size: 24),
          KeyboardGlyph.icon(Icons.keyboard_alt_outlined, size: 24),
          KeyboardGlyph.icon(Icons.assignment_outlined, size: 24),
          KeyboardGlyph.icon(Icons.palette, size: 24),
          KeyboardGlyph.icon(Icons.more_horiz, size: 24),
        ].indexed)
          KeyboardKeyData(
            flex: toolFlex,
            role: KeyboardKeyRole.tool,
            glyphs: [toolGlyph],
            gapBefore: toolIndex == 0 ? toolGap : null,
          ),
        KeyboardKeyData(
          flex: toolbarDividerFlex,
          role: KeyboardKeyRole.tool,
          glyphs: const [toolbarDivider],
          gapBefore: toolGap,
        ),
        const KeyboardKeyData(
          flex: 60,
          role: KeyboardKeyRole.tool,
          glyphs: [KeyboardGlyph.icon(Icons.mic, size: 24)],
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding.copyWith(top: 19),
      gap: gap,
      keys: [
        KeyboardKeyData(
          flex: tabFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [KeyboardGlyph.icon(Icons.keyboard_tab, size: 28)],
        ),
        for (final (letterIndex, letter) in topRow.characters.indexed)
          KeyboardKeyData(
            flex: letterFlex,
            glyphs: [
              KeyboardGlyph.text(letter, size: _pixelTabletLetterSize),
              KeyboardGlyph.text(
                '${(letterIndex + 1) % 10}',
                size: 12,
                alignment: const Alignment(0.85, -0.9),
                opacity: 0.8,
              ),
            ],
          ),
        KeyboardKeyData(
          flex: tabFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [
            KeyboardGlyph.icon(Icons.backspace_outlined, size: 23),
          ],
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding,
      gap: gap,
      keys: [
        KeyboardKeyData(
          flex: capsLockFlex - additionalLetterHalfFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [KeyboardGlyph.icon(Icons.keyboard_capslock, size: 26)],
        ),
        ..._buildLetterKeys(
          homeRow,
          flex: letterFlex,
          size: _pixelTabletLetterSize,
        ),
        KeyboardKeyData(
          flex: enterFlex - additionalLetterHalfFlex,
          role: KeyboardKeyRole.action,
          glyphs: const [KeyboardGlyph.icon(Icons.keyboard_return, size: 26)],
          gapBefore: enterGap,
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding,
      gap: gap,
      keys: [
        KeyboardKeyData(
          flex: leftShiftFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [shiftGlyph],
        ),
        ..._buildLetterKeys(
          '$bottomRow,.',
          flex: letterFlex,
          size: _pixelTabletLetterSize,
        ),
        KeyboardKeyData(
          flex: rightShiftFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [shiftGlyph],
        ),
      ],
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: rowPadding,
      gap: gap,
      keys: [
        KeyboardKeyData(
          flex: symbolsFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [KeyboardGlyph.text('?123', size: 19)],
        ),
        KeyboardKeyData(
          flex: symbolsFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [
            KeyboardGlyph.icon(
              Icons.sentiment_satisfied_alt_outlined,
              size: 26,
            ),
          ],
        ),
        KeyboardKeyData(flex: spaceFlex),
        KeyboardKeyData(
          flex: arrowFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [KeyboardGlyph.icon(Icons.arrow_left, size: 34)],
        ),
        KeyboardKeyData(
          flex: arrowFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [KeyboardGlyph.icon(Icons.arrow_right, size: 34)],
        ),
        KeyboardKeyData(
          flex: letterFlex,
          role: KeyboardKeyRole.modifier,
          glyphs: const [
            KeyboardGlyph.icon(Icons.keyboard_hide_outlined, size: 26),
          ],
        ),
      ],
    ),
    const KeyboardRowData(
      height: 24,
      padding: EdgeInsets.only(left: 13, top: 34, right: 13),
      keys: [
        KeyboardKeyData(
          flex: 1,
          role: KeyboardKeyRole.tool,
          glyphs: [
            KeyboardGlyph.icon(
              Icons.expand_more,
              size: 24,
              alignment: Alignment.centerLeft,
              opacity: 0.7,
            ),
          ],
        ),
        KeyboardKeyData(
          flex: 1,
          role: KeyboardKeyRole.tool,
          glyphs: [
            KeyboardGlyph.icon(
              Icons.keyboard_outlined,
              size: 22,
              alignment: Alignment.centerRight,
              opacity: 0.7,
            ),
          ],
        ),
      ],
    ),
  ];
}

/// The quarter turns making an icon pointing to the right point upwards.
const _upwards = 3;

const double _pixelKeyGap = 4.7;
const double _pixelLetterSize = 23;
const double _pixelTabletLetterSize = 31;

const _iPadLabelPadding = EdgeInsets.symmetric(horizontal: 13);

/// Returns the keyboard of an iOS device.
KeyboardData _buildIosKeyboard({
  required double height,
  required Color lightBackgroundColor,
  required double keyRadius,
  required List<KeyboardRowData> Function(KeyboardSettings settings) buildRows,
}) => KeyboardData(
  height: height,
  lightTheme: _buildIosLightTheme(
    backgroundColor: lightBackgroundColor,
    keyRadius: keyRadius,
  ),
  darkTheme: _buildIosDarkTheme(keyRadius: keyRadius),
  buildRows: buildRows,
);

/// Returns the light colors of the keyboard of an iOS device.
KeyboardThemeData _buildIosLightTheme({
  required Color backgroundColor,
  required double keyRadius,
}) => _buildIosTheme(
  backgroundColor: backgroundColor,
  foregroundColor: Colors.black,
  characterKeyColor: Colors.white,
  modifierKeyColor: const Color(0xFFAEB3BE),
  actionKeyColor: const Color(0xFF0F77F0),
  toolForegroundColor: const Color(0xFF50555C),
  shadowColor: const Color(0xFF8C8E94),
  keyRadius: keyRadius,
);

/// Returns the dark colors of the keyboard of an iOS device.
KeyboardThemeData _buildIosDarkTheme({required double keyRadius}) =>
    _buildIosTheme(
      backgroundColor: const Color(0xFF2B2B2D),
      foregroundColor: Colors.white,
      characterKeyColor: const Color(0xFF6B6B6D),
      modifierKeyColor: const Color(0xFF474749),
      actionKeyColor: const Color(0xFF0A84FF),
      toolForegroundColor: const Color(0xFFD0D3D9),
      shadowColor: const Color(0xFF1A1A1B),
      keyRadius: keyRadius,
    );

KeyboardThemeData _buildIosTheme({
  required Color backgroundColor,
  required Color foregroundColor,
  required Color characterKeyColor,
  required Color modifierKeyColor,
  required Color actionKeyColor,
  required Color toolForegroundColor,
  required Color shadowColor,
  required double keyRadius,
}) {
  final borderRadius = BorderRadius.circular(keyRadius);
  final modifierKeyStyle = KeyboardKeyStyle(
    foregroundColor: foregroundColor,
    backgroundColor: modifierKeyColor,
    shadowColor: shadowColor,
    borderRadius: borderRadius,
  );

  return KeyboardThemeData(
    backgroundColor: backgroundColor,
    characterKeyStyle: KeyboardKeyStyle(
      foregroundColor: foregroundColor,
      backgroundColor: characterKeyColor,
      shadowColor: shadowColor,
      borderRadius: borderRadius,
    ),
    modifierKeyStyle: modifierKeyStyle,
    symbolsKeyStyle: modifierKeyStyle,
    actionKeyStyle: KeyboardKeyStyle(
      foregroundColor: Colors.white,
      backgroundColor: actionKeyColor,
      shadowColor: shadowColor,
      borderRadius: borderRadius,
    ),
    toolKeyStyle: KeyboardKeyStyle(foregroundColor: toolForegroundColor),
  );
}

/// Returns the colors of the keyboard of a Google Pixel.
KeyboardThemeData _buildPixelTheme({
  required Color backgroundColor,
  required Color foregroundColor,
  required Color characterKeyColor,
  required Color modifierKeyColor,
  required Color symbolsKeyColor,
  required Color toolForegroundColor,
}) {
  const keyBorderRadius = BorderRadius.all(Radius.circular(8));
  const pillBorderRadius = BorderRadius.all(Radius.circular(35));

  return KeyboardThemeData(
    backgroundColor: backgroundColor,
    characterKeyStyle: KeyboardKeyStyle(
      foregroundColor: foregroundColor,
      backgroundColor: characterKeyColor,
      borderRadius: keyBorderRadius,
    ),
    modifierKeyStyle: KeyboardKeyStyle(
      foregroundColor: foregroundColor,
      backgroundColor: modifierKeyColor,
      borderRadius: keyBorderRadius,
    ),
    symbolsKeyStyle: KeyboardKeyStyle(
      foregroundColor: foregroundColor,
      backgroundColor: symbolsKeyColor,
      borderRadius: pillBorderRadius,
    ),
    actionKeyStyle: const KeyboardKeyStyle(
      foregroundColor: Color(0xFF1B1A1F),
      backgroundColor: Color(0xFFB6C5FF),
      borderRadius: pillBorderRadius,
    ),
    toolKeyStyle: KeyboardKeyStyle(foregroundColor: toolForegroundColor),
  );
}

/// Returns the three rows of letters of the keyboard of an iPhone.
///
/// The [homeRowIndent] is the space before the second row when it has fewer
/// letters than the first one, and [sideInset] the one kept on both sides of
/// every row.
List<KeyboardRowData> _buildIPhoneLettersRows(
  KeyboardLayout layout, {
  required double topPadding,
  required double keyHeight,
  required double letterSize,
  double rowGap = 11,
  double homeRowIndent = 22,
  double sideInset = 0,
}) {
  const double gap = 6;
  const fontWeight = FontWeight.w300;
  final [topRow, homeRow, bottomRow] = layout.lettersRows;
  final isHomeRowFull = homeRow.length == topRow.length;

  return [
    KeyboardRowData(
      height: keyHeight,
      padding: EdgeInsets.only(
        left: sideInset + 5,
        top: topPadding,
        right: sideInset + 6,
      ),
      gap: gap,
      keys: _buildLetterKeys(topRow, size: letterSize, fontWeight: fontWeight),
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: isHomeRowFull
          ? EdgeInsets.only(
              left: sideInset + 5,
              top: rowGap,
              right: sideInset + 6,
            )
          : EdgeInsets.only(
              left: sideInset + homeRowIndent,
              top: rowGap,
              right: sideInset + homeRowIndent - 5,
            ),
      gap: gap,
      keys: _buildLetterKeys(homeRow, size: letterSize, fontWeight: fontWeight),
    ),
    KeyboardRowData(
      height: keyHeight,
      padding: EdgeInsets.only(
        left: sideInset + 3,
        top: rowGap,
        right: sideInset + 3,
      ),
      gap: gap,
      keys: [
        const KeyboardKeyData(
          flex: 42,
          role: KeyboardKeyRole.modifier,
          glyphs: [
            KeyboardGlyph.icon(
              Icons.forward_outlined,
              size: 28,
              quarterTurns: _upwards,
            ),
          ],
        ),
        ..._buildLetterKeys(
          bottomRow,
          flex: 32,
          size: letterSize,
          fontWeight: fontWeight,
          firstKeyGapBefore: 13,
        ),
        const KeyboardKeyData(
          flex: 42,
          role: KeyboardKeyRole.modifier,
          glyphs: [KeyboardGlyph.icon(Icons.backspace_outlined, size: 23)],
          gapBefore: 12,
        ),
      ],
    ),
  ];
}

/// Returns one key per letter of [letters].
///
/// The [firstKeyGapBefore] is the space before the first one, when it differs
/// from the gap of the row.
List<KeyboardKeyData> _buildLetterKeys(
  String letters, {
  required double size,
  int flex = 1,
  FontWeight fontWeight = FontWeight.w400,
  double? firstKeyGapBefore,
}) => [
  for (final (letterIndex, letter) in letters.characters.indexed)
    KeyboardKeyData(
      flex: flex,
      glyphs: [KeyboardGlyph.text(letter, size: size, fontWeight: fontWeight)],
      gapBefore: letterIndex == 0 ? firstKeyGapBefore : null,
    ),
];

/// Returns the key typing [characters]: a single one, or the one typed with
/// shift followed by the one typed without.
KeyboardKeyData _buildIPadCharacterKey(String characters, {required int flex}) {
  if (characters.length == 1) {
    return KeyboardKeyData(
      flex: flex,
      glyphs: [KeyboardGlyph.text(characters, size: 22)],
    );
  }

  return KeyboardKeyData(
    flex: flex,
    glyphs: [
      KeyboardGlyph.text(
        characters[0],
        size: 20,
        alignment: const Alignment(0, -0.7),
      ),
      KeyboardGlyph.text(
        characters[1],
        size: 20,
        alignment: const Alignment(0, 0.7),
      ),
    ],
  );
}
