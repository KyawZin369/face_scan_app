import 'dart:math' as math;
import 'database_helper.dart';

/// Face matcher utility using cosine similarity
class FaceMatcher {
  /// Calculate cosine similarity between two embeddings
  /// Returns value between -1 and 1, where 1 means identical
  static double cosineSimilarity(List<double> embedding1, List<double> embedding2) {
    if (embedding1.length != embedding2.length) {
      throw Exception('Embeddings must have the same length');
    }

    double dotProduct = 0.0;
    double norm1 = 0.0;
    double norm2 = 0.0;

    for (int i = 0; i < embedding1.length; i++) {
      dotProduct += embedding1[i] * embedding2[i];
      norm1 += embedding1[i] * embedding1[i];
      norm2 += embedding2[i] * embedding2[i];
    }

    final magnitude = math.sqrt(norm1) * math.sqrt(norm2);
    if (magnitude == 0) return 0.0;

    return dotProduct / magnitude;
  }

  /// Calculate Euclidean distance between two embeddings
  static double euclideanDistance(List<double> embedding1, List<double> embedding2) {
    if (embedding1.length != embedding2.length) {
      throw Exception('Embeddings must have the same length');
    }

    double sum = 0.0;
    for (int i = 0; i < embedding1.length; i++) {
      final diff = embedding1[i] - embedding2[i];
      sum += diff * diff;
    }

    return math.sqrt(sum);
  }

  /// Find best match from a list of stored embeddings
  /// Returns the employee ID and similarity score if match is found
  static Map<String, dynamic>? findBestMatch(
    List<double> queryEmbedding,
    List<Map<String, dynamic>> storedFaces, {
    double threshold = 0.6, // Cosine similarity threshold
  }) {
    double bestSimilarity = -1.0;
    Map<String, dynamic>? bestMatch;

    for (final face in storedFaces) {
      final embeddingStr = face['embedding'] as String;
      final storedEmbedding = DatabaseHelper.parseEmbedding(embeddingStr);
      
      final similarity = cosineSimilarity(queryEmbedding, storedEmbedding);
      
      if (similarity > bestSimilarity && similarity >= threshold) {
        bestSimilarity = similarity;
        bestMatch = {
          'employee_id': face['employee_id'],
          'employee_name': face['employee_name'],
          'similarity': similarity,
        };
      }
    }

    return bestMatch;
  }
}

