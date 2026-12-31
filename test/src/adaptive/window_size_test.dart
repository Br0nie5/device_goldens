import 'package:device_goldens/device_goldens.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('WindowConfigData', () {
    const topLeft = Radius.circular(1);
    const topRight = Radius.circular(2);
    const bottomRight = Radius.circular(3);
    const bottomLeft = Radius.circular(4);
    const uprightBorderRadius = BorderRadius.only(
      topLeft: topLeft,
      topRight: topRight,
      bottomRight: bottomRight,
      bottomLeft: bottomLeft,
    );
    const phone = WindowConfigData(
      'phone',
      size: Size(300, 600),
      pixelDensity: 2,
      targetPlatform: TargetPlatform.android,
      borderRadius: uprightBorderRadius,
      safeAreaPadding: EdgeInsets.only(top: 20),
      rotatedSafeAreaPadding: EdgeInsets.only(left: 20),
    );

    testWidgets('Should follow the device when it is turned and turned back', (
      tester,
    ) async {
      tester.configureWindow(phone);

      expect(phone.orientation, Orientation.portrait);
      expect(phone.size, const Size(300, 600));
      expect(phone.safeAreaPadding, const EdgeInsets.only(top: 20));
      expect(phone.borderRadius, uprightBorderRadius);

      tester.rotateScreen(phone);

      expect(phone.name, 'phone');
      expect(phone.orientation, Orientation.landscape);
      expect(phone.size, const Size(600, 300));
      expect(phone.safeAreaPadding, const EdgeInsets.only(left: 20));
      expect(
        phone.borderRadius,
        const BorderRadius.only(
          topLeft: topRight,
          topRight: bottomRight,
          bottomRight: bottomLeft,
          bottomLeft: topLeft,
        ),
      );

      tester.rotateScreen(phone);

      expect(phone.orientation, Orientation.portrait);
      expect(phone.size, const Size(300, 600));
    });

    testWidgets('Should be upright in the window of another device', (
      tester,
    ) async {
      tester
        ..configureWindow(iPhone13)
        ..rotateScreen(iPhone13);

      expect(phone.orientation, Orientation.portrait);
    });

    testWidgets('Should be upright again once its window is configured', (
      tester,
    ) async {
      tester
        ..configureWindow(phone)
        ..rotateScreen(phone)
        ..configureWindow(phone);

      expect(phone.orientation, Orientation.portrait);
      expect(tester.view.physicalSize, const Size(600, 1200));
    });

    test('Should be equal to a device with the same values', () {
      WindowConfigData buildTablet() => WindowConfigData(
        'tablet',
        size: const Size(1000, 800),
        pixelDensity: 2,
        targetPlatform: TargetPlatform.iOS,
        borderRadius: BorderRadius.circular(20),
        safeAreaPadding: EdgeInsets.zero,
      );

      expect(buildTablet(), buildTablet());
      expect(buildTablet(), isNot(phone));
    });
  });
}
