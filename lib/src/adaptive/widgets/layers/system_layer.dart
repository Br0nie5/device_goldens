import 'package:device_goldens/device_goldens.dart';
import 'package:material_ui/material_ui.dart';

/// A layer drawing the system of a device over its [child]: its home
/// indicator.
class SystemLayer extends StatelessWidget {
  /// Creates the system layer of a device.
  const new({
    super.key,
    required this.windowConfig,
    required this.brightness,
    required this.child,
  });

  /// The device whose system is drawn.
  final WindowConfigData windowConfig;

  /// Whether the device is in light or dark mode.
  ///
  /// The home indicator is black in light mode and white in dark mode.
  final Brightness brightness;

  /// The widget drawn under the layer.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final homeIndicator = windowConfig.homeIndicator;

    if (homeIndicator == null) {
      return child;
    }

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          child,
          Positioned(
            bottom: homeIndicator.bottom,
            width: windowConfig.size.width,
            child: Center(
              child: Container(
                height: homeIndicator.size.height,
                width: homeIndicator.size.width,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(
                    homeIndicator.size.height,
                  ),
                  color: switch (brightness) {
                    Brightness.light => Colors.black,
                    Brightness.dark => Colors.white,
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
