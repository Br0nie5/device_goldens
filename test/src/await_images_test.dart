import 'dart:convert';

import 'package:device_goldens/device_goldens.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

/// A PNG image of 200 by 200 pixels, made of four squares of different colors.
final fourColorsImage = MemoryImage(
  base64Decode(
    'iVBORw0KGgoAAAANSUhEUgAAAMgAAADICAIAAAAiOjnJAAACO0lEQVR42u3SMRHAIAAEMDbGyq'
    'gZBtzUDB6KBRzVQbHwI0PuIiHlej5C/6qEii5iiSWWWGKJhVhiiSWWWGIhllhiiSWWWIglllhi'
    'iSUWYoklllhiiYVYYoklllhiIZZYYokllliIJZZYYoklFmKJJZZYYomFWGKJJZZYYiGWWGKJJZ'
    'ZYiCWWWGKJJRZiiSWWWGKJhVhiiSWWWGKhi1hiiSWWWGIhllhiiSWWWIglllhiiSUWYoklllhi'
    'iYVYYoklllhiIZZYYokllliIJZZYYoklFmKJJZZYYomFWGKJJZZYYiGWWGKJJZZYiCWWWGKJJR'
    'ZiiSWWWGKJhVhiiSWWWGIhllhiiSWWWIglllhiiSWWWMaIJZZYYoklFmKJJZZYYomFWGKJJZZY'
    'YiGWWGIdHqu9ndC4JyGxxBJLLLHEEssYscQSSyyxxEIsscQSSyyxEEssscQSSyzEEkssscQSC7'
    'HEEkssscRCLLHEEksssRBLLLHEEkssxBJLLLHEEguxxBJLLLHEQiyxxBJLLLEQSyyxxBJLLMQS'
    'SyyxxBILscQSSyyxxEIsscQSSyyxxDJGLLHEEksssRBLLLHEEkssxBJLLLHEEguxxBJLLLHEQi'
    'yxxBJLLLEQSyyxxBJLLMQSSyyxxBILscQSSyyxxEIsscQSSyyxEEssscQSSyzEEkssscQSC7HE'
    'EkssscRCLLHEEksssRBLLLHEEksssYwRSyyxxBJLLMQSSyyxxBILscQSSyyxxEIsscQ63AbIqK'
    'pYlEdmHAAAAABJRU5ErkJggg==',
  ),
);

void main() {
  group('awaitImages', () {
    testWidgets('should await image from Image widget', (tester) async {
      await tester.pumpWidget(Image(image: fourColorsImage));

      await tester.awaitImages();

      await expectLater(
        find.byType(Image),
        matchesGoldenFile('goldens/image.png'),
      );
    });

    testWidgets('should await image from BoxDecoration', (tester) async {
      await tester.pumpWidget(
        Container(
          decoration: BoxDecoration(
            color: Colors.red,
            image: DecorationImage(image: fourColorsImage),
          ),
        ),
      );

      await tester.awaitImages();

      await expectLater(
        find.byType(Container),
        matchesGoldenFile('goldens/box_decoration_image.png'),
      );
    });

    testWidgets('should await image from ShapeDecoration', (tester) async {
      await tester.pumpWidget(
        Container(
          decoration: ShapeDecoration(
            shape: const CircleBorder(),
            image: DecorationImage(image: fourColorsImage),
          ),
        ),
      );

      await tester.awaitImages();

      await expectLater(
        find.byType(Container),
        matchesGoldenFile('goldens/shape_decoration_image.png'),
      );
    });
  });
}
