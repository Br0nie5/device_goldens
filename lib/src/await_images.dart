import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// The loading of the images of the pumped widget tree.
extension AwaitImages on WidgetTester {
  /// Waits until the images of the pumped widget tree are ready to be drawn.
  ///
  /// It covers the [Image] widgets and the images of the decorations of the
  /// [DecoratedBox] widgets. Call it before comparing a golden file, which
  /// would otherwise miss them.
  Future<void> awaitImages() async {
    await runAsync(() async {
      for (final element in find.byType(Image).evaluate().toList()) {
        final widget = element.widget as Image;
        final image = widget.image;
        await precacheImage(image, element);
        await pumpAndSettle();
      }

      for (final element in find.byType(DecoratedBox).evaluate().toList()) {
        final widget = element.widget as DecoratedBox;
        final decoration = widget.decoration;
        final image = switch (decoration) {
          BoxDecoration() => decoration.image?.image,
          ShapeDecoration() => decoration.image?.image,
          _ => null,
        };
        if (image != null) {
          await precacheImage(image, element);
          await pumpAndSettle();
        }
      }
    });
  }
}
