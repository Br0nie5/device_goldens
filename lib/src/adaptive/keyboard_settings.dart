import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

/// The order of the letters of a virtual keyboard.
enum KeyboardLayout {
  /// The layout of most countries, such as the English-speaking ones.
  qwerty(['qwertyuiop', 'asdfghjkl', 'zxcvbnm']),

  /// The layout of France and Belgium.
  azerty(['azertyuiop', 'qsdfghjklm', "wxcvbn'"]);

  new(this.lettersRows);

  /// Returns the layout the keyboards of the devices have in [locale].
  ///
  /// It is [azerty] in French, except in Canada and in Switzerland, which don't
  /// use it, and [qwerty] in any other language.
  ///
  /// ```dart
  /// KeyboardLayout.fromLocale(const Locale('fr')); // KeyboardLayout.azerty
  /// KeyboardLayout.fromLocale(const Locale('fr', 'CA')); // KeyboardLayout.qwerty
  /// ```
  factory fromLocale(Locale locale) {
    const countriesWithoutAzerty = {'CA', 'CH'};

    return locale.languageCode == 'fr' &&
            !countriesWithoutAzerty.contains(locale.countryCode)
        ? azerty
        : qwerty;
  }

  /// The characters of the three rows of letters of a phone, from top to
  /// bottom.
  final List<String> lettersRows;
}

/// The texts written on the keys of a virtual keyboard, in English by default.
///
/// ```dart
/// const spanishLabels = KeyboardLabels(space: 'espacio', enter: 'intro');
/// ```
class KeyboardLabels extends Equatable {
  /// Creates the texts of a keyboard.
  const new({
    this.space = 'space',
    this.enter = 'return',
    this.delete = 'delete',
    this.tab = 'tab',
    this.capsLock = 'caps lock',
    this.shift = 'shift',
  });

  /// The text of the space bar.
  final String space;

  /// The text of the key validating the text.
  final String enter;

  /// The text of the key deleting a character.
  final String delete;

  /// The text of the tabulation key.
  final String tab;

  /// The text of the key locking the capital letters.
  final String capsLock;

  /// The text of the two shift keys.
  final String shift;

  @override
  List<Object?> get props => [space, enter, delete, tab, capsLock, shift];
}

/// The settings of the user a virtual keyboard follows: a light English QWERTY
/// keyboard by default.
///
/// ```dart
/// KeyboardSettings(
///   brightness: Brightness.dark,
///   layout: KeyboardLayout.fromLocale(locale),
///   labels: const KeyboardLabels(space: 'espace', enter: 'retour'),
/// );
/// ```
class KeyboardSettings extends Equatable {
  /// Creates the settings of a keyboard.
  const new({
    this.brightness = Brightness.light,
    this.layout = KeyboardLayout.qwerty,
    this.labels = const KeyboardLabels(),
  });

  /// Whether the device is in light or dark mode.
  ///
  /// It sets the colors of the keyboard, and the color of the home indicator,
  /// drawn even when the keyboard is closed: black in light mode, white in dark
  /// mode.
  final Brightness brightness;

  /// The order of the letters.
  final KeyboardLayout layout;

  /// The texts written on the keys.
  final KeyboardLabels labels;

  @override
  List<Object?> get props => [brightness, layout, labels];
}
