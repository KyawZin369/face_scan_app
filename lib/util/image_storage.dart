import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
// Import File - use dart:io on mobile, stub on web
import 'dart:io' if (dart.library.html) '../util/file_stub.dart' show File, Directory;

/// Utility for storing employee face images
class ImageStorage {
  /// Get the directory for storing employee images
  /// Note: Not supported on web
  static Future<Directory?> getImagesDirectory() async {
    if (kIsWeb) return null; // Web doesn't support file system
    
    final appDir = await getApplicationDocumentsDirectory();
    final imagesDir = Directory(path.join(appDir.path, 'employee_images'));
    
    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }
    
    return imagesDir;
  }

  /// Save an image file and return its path
  /// Note: Not supported on web
  static Future<String?> saveImage(dynamic imageFile, String employeeId) async {
    if (kIsWeb) return null; // Web doesn't support file system
    
    final imagesDir = await getImagesDirectory();
    if (imagesDir == null) return null;
    
    final file = imageFile as File;
    final extension = path.extension(file.path);
    final fileName = 'employee_${employeeId}_${DateTime.now().millisecondsSinceEpoch}$extension';
    final savedFile = File(path.join(imagesDir.path, fileName));
    
    // Copy the image to the storage directory
    await file.copy(savedFile.path);
    
    return savedFile.path;
  }

  /// Get image file by path
  /// Note: Not supported on web
  static File? getImageFile(String? imagePath) {
    if (kIsWeb || imagePath == null || imagePath.isEmpty) return null;
    final file = File(imagePath);
    if (file.existsSync()) {
      return file;
    }
    return null;
  }

  /// Delete an image file
  /// Note: Not supported on web
  static Future<bool> deleteImage(String? imagePath) async {
    if (kIsWeb || imagePath == null || imagePath.isEmpty) return false;
    try {
      final file = File(imagePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

  /// Get all stored image paths
  /// Note: Not supported on web
  static Future<List<String>> getAllImagePaths() async {
    if (kIsWeb) return [];
    
    final imagesDir = await getImagesDirectory();
    if (imagesDir == null || !await imagesDir.exists()) return [];
    
    final files = imagesDir.listSync();
    return files
        .whereType<File>()
        .map((file) => file.path)
        .toList();
  }
}

