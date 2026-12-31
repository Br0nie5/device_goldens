import 'dart:io';

import 'package:file/file.dart' as file;
import 'package:file/local.dart' as local;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as path;
import 'package:platform/platform.dart' as platf;

/// A package holding the fonts to load in the tests.
class Package {
  /// Creates a package, identified by its [name], its [relativePath], or
  /// both.
  new({this.name, this.relativePath})
    : assert(
        name != null || relativePath != null,
        'You should give either a name or a relativePath',
      );

  /// The name of the package, as in its `pubspec.yaml`.
  final String? name;

  /// The path of the package, relative to the package the tests run in.
  final String? relativePath;
}

/// Loads the fonts of a package, the Material icons and the font of the
/// simulated keyboards, so that the golden files show them instead of
/// placeholder boxes.
///
/// The fonts are the files of the `fonts` directory of the package at
/// [Package.relativePath], or of the package the tests run in when there is
/// none. Each file is named after its font family, as in `Poppins-Bold.ttf`.
/// With a [Package.name], the families are loaded as the ones of that
/// package (`packages/<name>/<family>`).
///
/// The `fonts` directory is optional without a [package]. With one, throws a
/// [FileSystemException] if the directory doesn't exist.
///
/// Call it from the `testExecutable` function of a
/// [`flutter_test_config.dart`](https://api.flutter.dev/flutter/flutter_test/flutter_test-library.html)
/// file:
///
/// ```dart
/// Future<void> testExecutable(FutureOr<void> Function() testMain) async {
///   await loadFontsFromPackage(
///     package: Package(name: 'my_theme', relativePath: '../my_theme'),
///   );
///   await testMain();
/// }
/// ```
Future<void> loadFontsFromPackage({Package? package}) async {
  TestWidgetsFlutterBinding.ensureInitialized();
  await _load(_loadFontsFromFontsDir(package));
  await _loadMaterialIconFont();
  await _loadKeyboardFont();
}

/// Returns the bytes of the fonts of the `fonts` directory of [package], per
/// font family.
Map<String, List<Future<ByteData>>> _loadFontsFromFontsDir([Package? package]) {
  final fontFamilyToData = <String, List<Future<ByteData>>>{};
  final currentDir = path.dirname(Platform.script.path);
  final fontsDirectory = path.join(
    currentDir,
    package == null || package.relativePath == null
        ? 'fonts'
        : '${package.relativePath}/fonts',
  );
  final prefix = package == null || package.name == null
      ? ''
      : 'packages/${package.name}/';
  final directory = Directory(fontsDirectory);
  if (package == null && !directory.existsSync()) {
    return fontFamilyToData;
  }

  for (final file in directory.listSync()) {
    if (file is File) {
      final fontFamily =
          prefix + path.basenameWithoutExtension(file.path).split('-').first;
      (fontFamilyToData[fontFamily] ??= []).add(
        file.readAsBytes().then((bytes) => ByteData.view(bytes.buffer)),
      );
    }
  }
  return fontFamilyToData;
}

Future<void> _load(Map<String, List<Future<ByteData>>> fontFamilyToData) async {
  final waitList = <Future<void>>[];
  for (final entry in fontFamilyToData.entries) {
    final loader = FontLoader(entry.key);
    entry.value.forEach(loader.addFont);
    waitList.add(loader.load());
  }
  await Future.wait(waitList);
}

/// The family of the font of the simulated keyboards.
const keyboardFontFamily = 'Roboto';

/// The package the font of the simulated keyboards is loaded as part of.
///
/// It keeps the font apart from the `Roboto` family, which would otherwise
/// change the texts of the tested widgets.
const keyboardFontPackage = 'device_goldens';

Future<void> _loadKeyboardFont() => _load({
  'packages/$keyboardFontPackage/$keyboardFontFamily': [
    _readMaterialFont('Roboto-Light.ttf'),
    _readMaterialFont('Roboto-Regular.ttf'),
  ],
});

Future<void> _loadMaterialIconFont() => _load({
  'MaterialIcons': [_readMaterialFont('MaterialIcons-Regular.otf')],
});

/// Returns the bytes of a font the Flutter SDK holds.
Future<ByteData> _readMaterialFont(String fileName) {
  const file.FileSystem fs = local.LocalFileSystem();
  final platform = platf.NativePlatform.current!;
  final flutterRoot = fs.directory(platform.environment['FLUTTER_ROOT']);

  final font = flutterRoot.childFile(
    fs.path.join('bin', 'cache', 'artifacts', 'material_fonts', fileName),
  );

  return Future<ByteData>.syncValue(font.readAsBytesSync().buffer.asByteData());
}
