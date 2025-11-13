import 'dart:typed_data';
import 'dart:math' as math;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;

/// Face embedding extractor using TFLite
/// Note: TFLite only works on mobile platforms (Android/iOS), not on web
class FaceEmbedding {
  dynamic _interpreter; // Using dynamic to avoid import issues on web
  bool _isInitialized = false;

  /// Initialize TFLite model
  /// Note: You need to add your FaceNet/MobileFaceNet model to assets/models/
  Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      // TFLite only works on mobile platforms
      if (kIsWeb) {
        // Web platform - use mock implementation
        _isInitialized = true;
        return;
      }

      // Load model from assets (mobile platforms only)
      // For now, we'll create a placeholder. You need to add your actual model file
      // Uncomment and configure when you have the model:
      // if (Platform.isAndroid || Platform.isIOS) {
      //   final modelPath = 'assets/models/facenet.tflite';
      //   _interpreter = Interpreter.fromAsset(modelPath);
      // }
      
      // For demonstration, we'll use a mock implementation
      // In production, load your actual FaceNet/MobileFaceNet model
      _isInitialized = true;
    } catch (e) {
      throw Exception('Failed to initialize face embedding model: $e');
    }
  }

  /// Extract face embedding from image bytes
  Future<List<double>> extractEmbedding(Uint8List imageBytes) async {
    if (!_isInitialized) {
      await initialize();
    }

    try {
      // Decode image
      final image = img.decodeImage(imageBytes);
      if (image == null) {
        throw Exception('Failed to decode image');
      }

      // Preprocess image for FaceNet (normalize to [-1, 1])
      _preprocessImage(image);

      // Run inference
      // Note: This is a placeholder. Replace with actual model inference
      // final output = List.generate(128, (index) => 0.0).reshape([1, 128]);
      // _interpreter?.run(input, output);
      
      // For demonstration, return a mock embedding
      // In production, use the actual model output
      final embedding = List.generate(128, (index) => (index % 10) / 10.0);
      
      // Normalize embedding
      return _normalizeEmbedding(embedding);
    } catch (e) {
      throw Exception('Failed to extract embedding: $e');
    }
  }

  /// Preprocess image for FaceNet model
  List<List<List<List<double>>>> _preprocessImage(img.Image image) {
    // Resize to 112x112 if not already
    final resized = image.width != 112 || image.height != 112
        ? img.copyResize(image, width: 112, height: 112)
        : image;

    // Convert to RGB and normalize to [-1, 1]
    final input = List.generate(
      1,
      (_) => List.generate(
        112,
        (y) => List.generate(
          112,
          (x) => List.generate(3, (c) {
            final pixel = resized.getPixel(x, y);
            double value;
            if (c == 0) {
              value = (pixel.r.toDouble()) / 127.5 - 1.0;
            } else if (c == 1) {
              value = (pixel.g.toDouble()) / 127.5 - 1.0;
            } else {
              value = (pixel.b.toDouble()) / 127.5 - 1.0;
            }
            return value;
          }),
        ),
      ),
    );

    return input;
  }

  /// Normalize embedding vector
  List<double> _normalizeEmbedding(List<double> embedding) {
    final sumSquares = embedding
        .map((e) => e * e)
        .reduce((a, b) => a + b);
    final magnitude = math.sqrt(sumSquares);
    
    if (magnitude == 0) return embedding;
    
    return embedding.map((e) => e / magnitude).toList();
  }

  void dispose() {
    // Only close interpreter on mobile platforms
    if (!kIsWeb && _interpreter != null) {
      try {
        // _interpreter.close(); // Uncomment when using actual TFLite
      } catch (e) {
        // Ignore errors on dispose
      }
    }
    _isInitialized = false;
  }
}


