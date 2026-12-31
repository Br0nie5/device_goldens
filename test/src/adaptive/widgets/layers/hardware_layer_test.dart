import 'package:device_goldens/src/adaptive/widgets/layers/hardware_layer.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  group('NotchClippers', () {
    testWidgets('should call NotchLeftClipper shouldReclip on rebuild', (
      tester,
    ) async {
      final notchLeftClipper = NotchLeftClipper();

      await tester.pumpWidget(
        ClipPath(
          clipper: notchLeftClipper,
          child: Container(height: 3, width: 3, color: Colors.black),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        (find.byType(ClipPath).evaluate().first.widget as ClipPath).clipper,
        notchLeftClipper,
      );

      await tester.pumpWidget(
        ClipPath(
          clipper: NotchLeftClipper(),
          child: Container(height: 3, width: 3, color: Colors.black),
        ),
      );

      expect(
        (find.byType(ClipPath).evaluate().first.widget as ClipPath).clipper,
        isNot(notchLeftClipper),
      );
    });

    testWidgets('should call NotchRightClipper shouldReclip on rebuild', (
      tester,
    ) async {
      final notchRightClipper = NotchRightClipper();

      await tester.pumpWidget(
        ClipPath(
          clipper: notchRightClipper,
          child: Container(height: 3, width: 3, color: Colors.black),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        (find.byType(ClipPath).evaluate().first.widget as ClipPath).clipper,
        notchRightClipper,
      );

      await tester.pumpWidget(
        ClipPath(
          clipper: NotchRightClipper(),
          child: Container(height: 3, width: 3, color: Colors.black),
        ),
      );

      expect(
        (find.byType(ClipPath).evaluate().first.widget as ClipPath).clipper,
        isNot(notchRightClipper),
      );
    });
  });
}
