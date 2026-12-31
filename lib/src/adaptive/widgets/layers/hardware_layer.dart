import 'package:device_goldens/device_goldens.dart';
import 'package:material_ui/material_ui.dart';

/// A layer drawing the hardware of a device over its [child]: its rounded
/// corners, its notch and its punch hole.
class HardwareLayer extends StatelessWidget {
  /// Creates the hardware layer of a device.
  const new({super.key, required this.windowConfig, required this.child});

  /// The device whose hardware is drawn.
  final WindowConfigData windowConfig;

  /// The widget drawn under the layer.
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: windowConfig.borderRadius,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Stack(
          children: [
            child,
            Positioned.fill(
              child: RotatedBox(
                quarterTurns: windowConfig.isRotated ? 3 : 0,
                child: Stack(
                  children: [_Notch(windowConfig), _PunchHole(windowConfig)],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Notch extends StatelessWidget {
  const new(this.windowConfig);

  final WindowConfigData windowConfig;

  @override
  Widget build(BuildContext context) {
    final notchSize = windowConfig.notchSize;

    if (notchSize == null) {
      return const SizedBox();
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _NotchCorner(clipper: NotchLeftClipper()),
        Container(
          height: notchSize.height,
          width: notchSize.width,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(notchSize.height * 0.625),
              bottomRight: Radius.circular(notchSize.height * 0.625),
            ),
          ),
        ),
        _NotchCorner(clipper: NotchRightClipper()),
      ],
    );
  }
}

class _PunchHole extends StatelessWidget {
  const new(this.windowConfig);

  final WindowConfigData windowConfig;

  @override
  Widget build(BuildContext context) {
    final punchHole = windowConfig.punchHole;

    if (punchHole == null) {
      return const SizedBox();
    }

    return Positioned(
      top: punchHole.offset.dy,
      left: punchHole.offset.dx,
      child: Container(
        height: punchHole.size,
        width: punchHole.size,
        decoration: const BoxDecoration(
          color: Colors.black,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

class _NotchCorner extends StatelessWidget {
  const new({required this.clipper});

  final CustomClipper<Path> clipper;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: clipper,
      child: Container(height: 3, width: 3, color: Colors.black),
    );
  }
}

/// The clipper of the rounded corner on the left of a notch, visible for
/// its tests only.
@visibleForTesting
class NotchLeftClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..relativeArcToPoint(
        Offset(-size.width, -size.height),
        clockwise: false,
        radius: Radius.circular(size.width),
      );
  }

  @override
  bool shouldReclip(NotchLeftClipper oldClipper) => oldClipper != this;
}

/// The clipper of the rounded corner on the right of a notch, visible for
/// its tests only.
@visibleForTesting
class NotchRightClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(size.width, 0)
      ..relativeArcToPoint(
        Offset(-size.width, size.height),
        clockwise: false,
        radius: Radius.circular(size.width),
      )
      ..lineTo(0, -size.height);
  }

  @override
  bool shouldReclip(NotchRightClipper oldClipper) => oldClipper != this;
}
