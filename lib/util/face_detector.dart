import 'dart:io';
import 'dart:typed_data';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:image/image.dart' as img;

/// Face detector utility using Google ML Kit
class FaceDetectorUtil {
  late final FaceDetector _faceDetector;

  FaceDetectorUtil() {
    final options = FaceDetectorOptions(
      enableContours: false,
      enableLandmarks: false,
      enableClassification: false,
      enableTracking: false,
      minFaceSize: 0.1,
    );
    _faceDetector = FaceDetector(options: options);
  }

  /// Detect faces in an image file
  Future<List<Face>> detectFacesInImage(File imageFile) async {
    final inputImage = InputImage.fromFilePath(imageFile.path);
    final faces = await _faceDetector.processImage(inputImage);
    return faces;
  }

  /// Detect faces in image bytes
  /// Note: This method requires proper image metadata setup
  /// For now, use detectFacesInImage with a saved file instead
  Future<List<Face>> detectFacesInBytes(Uint8List imageBytes) async {
    // For bytes detection, we need to save to temp file first
    // This is a simplified version - in production, handle bytes properly
    throw UnimplementedError('Use detectFacesInImage with File instead');
  }

  /// Crop face from image
  Future<Uint8List?> cropFace(File imageFile, Face face) async {
    try {
      final imageBytes = await imageFile.readAsBytes();
      final image = img.decodeImage(imageBytes);
      
      if (image == null) return null;

      final boundingBox = face.boundingBox;
      final x = boundingBox.left.toInt();
      final y = boundingBox.top.toInt();
      final width = boundingBox.width.toInt();
      final height = boundingBox.height.toInt();

      // Add padding
      final padding = 20;
      final cropX = (x - padding).clamp(0, image.width);
      final cropY = (y - padding).clamp(0, image.height);
      final cropWidth = (width + padding * 2).clamp(0, image.width - cropX);
      final cropHeight = (height + padding * 2).clamp(0, image.height - cropY);

      final cropped = img.copyCrop(
        image,
        x: cropX,
        y: cropY,
        width: cropWidth,
        height: cropHeight,
      );

      // Resize to 112x112 (standard for FaceNet)
      final resized = img.copyResize(cropped, width: 112, height: 112);
      
      return Uint8List.fromList(img.encodePng(resized));
    } catch (e) {
      return null;
    }
  }

  void dispose() {
    _faceDetector.close();
  }
}

