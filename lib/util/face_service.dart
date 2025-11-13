import 'package:flutter/foundation.dart' show debugPrint;
import 'dart:io';
import 'face_detector.dart';
import 'face_embedding.dart';
import 'face_matcher.dart';
import 'database_helper.dart';
import 'image_storage.dart';

/// Main service for face recognition operations
class FaceService {
  final FaceDetectorUtil _faceDetector = FaceDetectorUtil();
  final FaceEmbedding _faceEmbedding = FaceEmbedding();
  final DatabaseHelper _database = DatabaseHelper.instance;

  /// Register a face for an employee
  Future<Map<String, dynamic>> registerFace({
    required File imageFile,
    required String employeeId,
    required String employeeName,
  }) async {
    try {
      // Detect face
      final faces = await _faceDetector.detectFacesInImage(imageFile);
      
      if (faces.isEmpty) {
        return {
          'success': false,
          'message': 'No face detected in the image',
        };
      }

      if (faces.length > 1) {
        return {
          'success': false,
          'message': 'Multiple faces detected. Please use an image with only one face',
        };
      }

      // Crop face
      final croppedFace = await _faceDetector.cropFace(imageFile, faces.first);
      if (croppedFace == null) {
        return {
          'success': false,
          'message': 'Failed to crop face from image',
        };
      }

      // Extract embedding
      await _faceEmbedding.initialize();
      final embedding = await _faceEmbedding.extractEmbedding(croppedFace);

      // Save the original image (only on mobile, not web)
      String? imagePath;
      try {
        imagePath = await ImageStorage.saveImage(imageFile, employeeId);
      } catch (e) {
        // If image saving fails, continue without image path
        debugPrint('Warning: Failed to save image: $e');
      }

      // Save to database with image path
      await _database.saveFaceEmbedding(
        employeeId: employeeId,
        employeeName: employeeName,
        embedding: embedding,
        imagePath: imagePath,
      );

      return {
        'success': true,
        'message': 'Face registered successfully',
        'image_path': imagePath,
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Error registering face: ${e.toString()}',
      };
    }
  }

  /// Recognize face from image
  Future<Map<String, dynamic>> recognizeFace(File imageFile) async {
    try {
      // Detect face
      final faces = await _faceDetector.detectFacesInImage(imageFile);
      
      if (faces.isEmpty) {
        return {
          'success': false,
          'message': 'No face detected in the image',
        };
      }

      if (faces.length > 1) {
        return {
          'success': false,
          'message': 'Multiple faces detected. Please use an image with only one face',
        };
      }

      // Crop face
      final croppedFace = await _faceDetector.cropFace(imageFile, faces.first);
      if (croppedFace == null) {
        return {
          'success': false,
          'message': 'Failed to crop face from image',
        };
      }

      // Extract embedding
      await _faceEmbedding.initialize();
      final embedding = await _faceEmbedding.extractEmbedding(croppedFace);

      // Get all stored faces
      final storedFaces = await _database.getAllFaces();
      
      if (storedFaces.isEmpty) {
        return {
          'success': false,
          'message': 'No registered faces found. Please register a face first',
        };
      }

      // Find best match
      final match = FaceMatcher.findBestMatch(embedding, storedFaces);

      if (match == null) {
        return {
          'success': false,
          'message': 'Face not recognized. No match found',
        };
      }

      return {
        'success': true,
        'message': 'Face recognized successfully',
        'employee_id': match['employee_id'],
        'employee_name': match['employee_name'],
        'similarity': match['similarity'],
        'image_path': match['image_path'], // Include saved image path
      };
    } catch (e) {
      return {
        'success': false,
        'message': 'Error recognizing face: ${e.toString()}',
      };
    }
  }

  /// Get all registered employees
  Future<List<Map<String, dynamic>>> getRegisteredEmployees() async {
    return await _database.getAllFaces();
  }

  /// Delete employee face and associated image
  Future<bool> deleteEmployeeFace(String employeeId) async {
    final record = await _database.deleteFaceByEmployeeId(employeeId);
    
    if (record != null) {
      // Delete the associated image file
      final imagePath = record['image_path'] as String?;
      if (imagePath != null) {
        await ImageStorage.deleteImage(imagePath);
      }
      return true;
    }
    
    return false;
  }

  void dispose() {
    _faceDetector.dispose();
    _faceEmbedding.dispose();
  }
}

