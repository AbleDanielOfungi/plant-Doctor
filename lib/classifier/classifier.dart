//classifier.dart
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class TomatoClassifier {
  late Interpreter interpreter;
  late List<String> labels;
  final int inputSize = 224;

  Future<void> loadModel() async {
    // Load model
    interpreter = await Interpreter.fromAsset('assets/previous4/final.tflite');

    // Load labels
    final labelsData = await rootBundle.loadString(
      'assets/previous4/labels.txt',
    );
    labels =
        labelsData
            .split('\n')
            .map((e) => e.trim())
            .where((e) => e.isNotEmpty)
            .toList();

    if (labels.length != 10) {
      throw Exception("Expected 10 classes, found ${labels.length}");
    }

    print("✅ Model and labels loaded with ${labels.length} classes.");
  }

  Uint8List preprocessImage(File imageFile) {
    final imageBytes = imageFile.readAsBytesSync();
    final image = img.decodeImage(imageBytes)!;
    final resized = img.copyResize(image, width: inputSize, height: inputSize);
    return Uint8List.fromList(img.encodeJpg(resized));
  }

  List<List<List<List<double>>>> _convertImageToInput(Uint8List imageBytes) {
    final image = img.decodeImage(imageBytes)!;
    return List.generate(
      1,
      (_) => List.generate(inputSize, (y) {
        return List.generate(inputSize, (x) {
          final pixel = image.getPixel(x, y);
          return [pixel.r / 255.0, pixel.g / 255.0, pixel.b / 255.0];
        });
      }),
    );
  }

  Future<List<Map<String, dynamic>>> classifyImage(File imageFile) async {
    final processedImage = preprocessImage(imageFile);
    final input = _convertImageToInput(processedImage);

    final output = List.filled(labels.length, 0.0).reshape([1, labels.length]);
    interpreter.run(input, output);

    final results = List.generate(labels.length, (i) {
      return {
        "class": labels[i],
        "confidence": "${(output[0][i] * 100).toStringAsFixed(2)}%",
      };
    });

    results.sort(
      (a, b) => double.parse(
        b['confidence']!.replaceAll('%', ''),
      ).compareTo(double.parse(a['confidence']!.replaceAll('%', ''))),
    );

    return results;
  }

  void close() {
    interpreter.close();
  }
}
