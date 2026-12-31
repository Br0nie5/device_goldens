# device_goldens_example

---

Demonstrates how to use the `device_goldens` package.

- `lib/sign_in_screen.dart` is the screen to test.
- `test/flutter_test_config.dart` loads the fonts of the `fonts` directory.
- `test/sign_in_screen_test.dart` compares the screen with its golden files, on
  every device, in light and dark mode, with the keyboard open and with the
  device turned.
- `test/preview/` holds the golden files.

Run the tests, or generate the golden files again:

```sh
flutter test
flutter test --update-goldens
```
