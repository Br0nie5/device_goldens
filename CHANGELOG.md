## 0.1.0

- Initial release
- Add the `iPadMini` device, a 6th generation iPad mini that starts in portrait,
  with its `iPadMiniKeyboard` and `iPadMiniLandscapeKeyboard`.
- `iPadMini` is one of the default devices: the tests that don't give
  `deviceConfigsOverride` need new golden files for it. Generate only
  these with `flutter test --update-goldens --name iPad_mini`.
- The home indicator is white when the `brightness` of the `KeyboardSettings` is
  dark, instead of black: the dark golden files of the devices with a home
  indicator (`iPhone13`, `pixel5`, `iPadPro`, `iPadMini` and `pixelTablet`) must
  be generated again.
