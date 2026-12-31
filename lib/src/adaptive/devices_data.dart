import 'package:device_goldens/device_goldens.dart';
import 'package:material_ui/material_ui.dart';

/// The [WindowConfigData] of an iPhone 8.
final iPhone8 = WindowConfigData(
  'iPhone_8',
  size: const Size(375, 667),
  pixelDensity: 2,
  safeAreaPadding: EdgeInsets.zero,
  keyboard: iPhone8Keyboard,
  rotatedKeyboard: iPhone8LandscapeKeyboard,
  borderRadius: BorderRadius.zero,
  targetPlatform: TargetPlatform.iOS,
);

/// The [WindowConfigData] of an iPhone 13.
final iPhone13 = WindowConfigData(
  'iPhone_13',
  size: const Size(390, 844),
  pixelDensity: 3,
  safeAreaPadding: const EdgeInsets.only(top: 47, bottom: 34),
  rotatedSafeAreaPadding: const EdgeInsets.only(
    left: 47,
    right: 47,
    bottom: 21,
  ),
  keyboard: iPhone13Keyboard,
  rotatedKeyboard: iPhone13LandscapeKeyboard,
  borderRadius: BorderRadius.circular(48),
  homeIndicator: const HomeIndicatorData(8, Size(135, 5)),
  rotatedHomeIndicator: const HomeIndicatorData(8, Size(217, 5)),
  notchSize: const Size(154, 32),
  targetPlatform: TargetPlatform.iOS,
);

/// The [WindowConfigData] of a Google Pixel 5.
final pixel5 = WindowConfigData(
  'pixel_5',
  size: const Size(360, 764),
  pixelDensity: 3,
  safeAreaPadding: const EdgeInsets.only(top: 24),
  rotatedSafeAreaPadding: const EdgeInsets.only(left: 37, top: 24),
  keyboard: pixel5Keyboard,
  rotatedKeyboard: pixel5LandscapeKeyboard,
  borderRadius: BorderRadius.circular(32),
  homeIndicator: const HomeIndicatorData(8, Size(72, 2)),
  targetPlatform: TargetPlatform.android,
  punchHole: const PunchHoleData(Offset(12, 12), 25),
);

/// The [WindowConfigData] of a Google Pixel Tablet.
final pixelTablet = WindowConfigData(
  'pixel_tablet',
  size: const Size(1280, 800),
  pixelDensity: 2,
  safeAreaPadding: const EdgeInsets.only(top: 24),
  keyboard: pixelTabletKeyboard,
  rotatedKeyboard: pixelTabletPortraitKeyboard,
  borderRadius: BorderRadius.circular(24),
  homeIndicator: const HomeIndicatorData(6, Size(220, 3)),
  targetPlatform: TargetPlatform.android,
);

/// The [WindowConfigData] of a 12.9" iPad Pro.
final iPadPro = WindowConfigData(
  'iPad_pro',
  size: const Size(1366, 1024),
  pixelDensity: 2,
  safeAreaPadding: const EdgeInsets.only(top: 24, bottom: 20),
  keyboard: iPadProKeyboard,
  rotatedKeyboard: iPadProPortraitKeyboard,
  borderRadius: BorderRadius.circular(24),
  homeIndicator: const HomeIndicatorData(8, Size(315, 5)),
  targetPlatform: TargetPlatform.iOS,
);

/// The [WindowConfigData] of a 6th generation iPad mini, the 8.3" one.
final iPadMini = WindowConfigData(
  'iPad_mini',
  size: const Size(744, 1133),
  pixelDensity: 2,
  safeAreaPadding: const EdgeInsets.only(top: 24, bottom: 20),
  keyboard: iPadMiniKeyboard,
  rotatedKeyboard: iPadMiniLandscapeKeyboard,
  borderRadius: BorderRadius.circular(21.5),
  homeIndicator: const HomeIndicatorData(8, Size(229, 5)),
  rotatedHomeIndicator: const HomeIndicatorData(8, Size(261, 5)),
  targetPlatform: TargetPlatform.iOS,
);

/// The [WindowConfigData] of a basic 1080p web or desktop window.
const desktop = WindowConfigData(
  'desktop',
  size: Size(1920, 1080),
  pixelDensity: 1,
  safeAreaPadding: EdgeInsets.zero,
  borderRadius: BorderRadius.zero,
  targetPlatform: TargetPlatform.linux,
);
