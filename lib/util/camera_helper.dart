import 'package:camera/camera.dart';

/// Camera helper utility
class CameraHelper {
  /// Check if device has camera available
  static Future<bool> hasCamera() async {
    try {
      final cameras = await availableCameras();
      return cameras.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Get available cameras
  static Future<List<CameraDescription>> getAvailableCameras() async {
    try {
      return await availableCameras();
    } catch (e) {
      return [];
    }
  }
}

