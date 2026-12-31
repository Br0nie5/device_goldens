# device_goldens

---

Golden tests that look like real devices.

| iPhone 13 | With the keyboard | Pixel 5, dark |
| --- | --- | --- |
| ![Sign in screen on an iPhone 13](example/test/preview/sign_in_screen/iPhone_13-sign_in_screen_light.png) | ![Sign in screen on an iPhone 13 with the keyboard open](example/test/preview/sign_in_screen/iPhone_13-sign_in_screen_with_keyboard.png) | ![Sign in screen on a Pixel 5 in dark mode](example/test/preview/sign_in_screen/pixel_5-sign_in_screen_dark.png) |

A golden test runs once per device, in a window with the size, the pixel
density, the safe areas and the platform of that device. What the device shows
over the screen is drawn too: rounded corners, notch, punch hole, home
indicator, and the keyboard while a text field has the focus.

The available devices are `iPhone8`, `iPhone13`, `pixel5`, `iPadPro`,
`iPadMini`, `pixelTablet` and `desktop`.

---

## Table of content

- [Table of content](#table-of-content)
- [Setup local](#setup-local)
- [Setup CI](#setup-ci)
- [Usage](#usage)
  - [Choosing the devices](#choosing-the-devices)
  - [Turning the devices](#turning-the-devices)
  - [Setting the keyboard](#setting-the-keyboard)
  - [Combining the devices with other variants](#combining-the-devices-with-other-variants)
- [Example](#example)
- [Contributing](#contributing)

## Setup local

The package is not on pub.dev yet. In your `pubspec.yaml`, add it from its
repository to your `dev_dependencies`:

```yaml
dev_dependencies:
  device_goldens:
    git: https://github.com/Br0nie5/device_goldens.git
```

Load the fonts in a `test/flutter_test_config.dart` file, otherwise the golden
files show boxes in place of the texts. `loadFontsFromPackage` reads the
`fonts` directory of the package, where each file is named after its font
family (`Poppins-Bold.ttf`), and adds the Material icons and the font of the
keyboards. The directory is optional if you have no font of your own:

```dart
import 'dart:async';

import 'package:device_goldens/device_goldens.dart';

Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  await loadFontsFromPackage();
  await testMain();
}
```

Generate the golden files, then compare the widgets with them:

```sh
flutter test --update-goldens
flutter test
```

## Setup CI

Flutter doesn't draw the texts exactly the same way on every operating system
and in every version. Run the tests in your CI with the operating system and the
Flutter version that generated the golden files.

## Usage

`testAdaptiveWidgets` runs the test on every device, `AdaptiveWrapper` draws
the device around the widget, and `expectGolden` waits for the images, then
compares the golden file:

```dart
testAdaptiveWidgets('should render', (tester, windowConfig) async {
  await tester.pumpWidget(
    AdaptiveWrapper(
      windowConfig: windowConfig,
      tester: tester,
      child: const MaterialApp(home: MyScreen()),
    ),
  );

  await tester.expectGolden<MyScreen>(windowConfig);
});
```

The golden files are written next to the test, one per device:
`preview/my_screen/iPhone_13-my_screen.png`.

### Choosing the devices

Give `deviceConfigsOverride` the devices of a test. A `WindowConfigData`
describes a device of your own:

```dart
final smallPhone = WindowConfigData(
  'small_phone',
  size: const Size(320, 568),
  pixelDensity: 2,
  safeAreaPadding: const EdgeInsets.only(top: 20),
  borderRadius: BorderRadius.zero,
  targetPlatform: TargetPlatform.android,
  keyboard: pixel5Keyboard,
);

testAdaptiveWidgets(
  'should render on small screens',
  (tester, windowConfig) async {
    // ...
  },
  deviceConfigsOverride: {smallPhone, iPhone8},
);
```

### Turning the devices

A test starts with the device upright, the way it is held the most: a phone and
the small `iPadMini` in portrait, the larger `iPadPro` and `pixelTablet` in
landscape. `rotateScreen` turns it, and turns it back the next time. The
keyboard stays open if it was:

```dart
tester.rotateScreen(windowConfig);
await tester.pumpAndSettle();

await tester.expectGolden<MyScreen>(
  windowConfig,
  suffix: windowConfig.orientation.name,
);
```

The `windowConfig` follows the window: its `orientation`, `size`,
`safeAreaPadding`, `keyboard` and other values are the ones of the device as it
is held. Its `name` stays the same, so give `expectGolden` a suffix to keep the
golden files of both orientations: `iPhone_13-my_screen_landscape.png`.

To start a test with the device turned, call `rotateScreen` before pumping the
widget.

The notch, the punch hole and the rounded corners turn with the device, its top
going to the left. The safe areas, the keyboard and the home indicator are not
the same once turned: a device of your own gives them with
`rotatedSafeAreaPadding`, `rotatedKeyboard` and `rotatedHomeIndicator`, and
keeps the upright ones otherwise.

### Setting the keyboard

The keyboard is a light English QWERTY one by default. The `keyboardSettings`
of the `AdaptiveWrapper` make it follow the user your test simulates:

```dart
AdaptiveWrapper(
  windowConfig: windowConfig,
  tester: tester,
  keyboardSettings: KeyboardSettings(
    brightness: Brightness.dark,
    layout: KeyboardLayout.fromLocale(locale),
    labels: const KeyboardLabels(space: 'espace', enter: 'retour'),
  ),
  child: const MaterialApp(home: MyScreen()),
)
```

The `brightness` also sets the color of the home indicator, drawn even when the
keyboard is closed: black in light mode, white in dark mode. Give it the
brightness of your theme in every dark test, otherwise the indicator can't be
seen on the dark screen.

`KeyboardLayout.fromLocale` returns the layout of a locale: AZERTY in French,
except in Canada and in Switzerland, and QWERTY otherwise.

The available devices have `iPhone8Keyboard`, `iPhone13Keyboard`,
`pixel5Keyboard`, `iPadProKeyboard`, `iPadMiniKeyboard` and
`pixelTabletKeyboard`, and once turned `iPhone8LandscapeKeyboard`,
`iPhone13LandscapeKeyboard`, `pixel5LandscapeKeyboard`,
`iPadProPortraitKeyboard`, `iPadMiniLandscapeKeyboard` and
`pixelTabletPortraitKeyboard`. Their keys share the width of the screen, so a
device of your own may use any of them. To draw another keyboard, give your
device a `KeyboardData`: a light and a dark `KeyboardThemeData`, and the rows of
keys.

The keyboards are drawn with the Roboto font and the Material icons of the
Flutter SDK, which `loadFontsFromPackage` loads. The finders of a test don't
find their keys: `find.text('return')` only finds the texts of your widgets.

### Combining the devices with other variants

The `variant` of a test is combined with the devices. `NamedValueVariant`
names its values in the names of the tests, and `CombinedVariants` combines
two variants into one:

```dart
final themeModeVariant = NamedValueVariant({
  ThemeMode.light.named('light'),
  ThemeMode.dark.named('dark'),
}, name: 'ThemeMode');

testAdaptiveWidgets('should render', (tester, windowConfig) async {
  final themeMode = themeModeVariant.currentValue!;

  // Pump the widget with themeMode.value...

  await tester.expectGolden<MyScreen>(windowConfig, suffix: themeMode.name);
}, variant: themeModeVariant);
```

## Example

The [example](example) project tests a sign in screen on every device, in light
and dark mode, with the keyboard open and with the device turned.

## Contributing

The Flutter version is pinned in `.fvmrc`, and the golden files are generated on
Linux arm64, as in the CI. Run `lefthook install` once to check your commits.

```sh
flutter analyze
./scripts/test.sh                   # runs the tests
./scripts/test.sh --coverage        # also fails under 100% of coverage
./scripts/test.sh --update-goldens  # generates the golden files again
./scripts/vulnerabilities_scan.sh   # needs osv-scanner
```
