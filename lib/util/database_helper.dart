import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

/// Database helper for storing face embeddings
/// 
/// Database Storage Locations:
/// - **Android**: /data/data/<package_name>/databases/faces.db
/// - **iOS**: <App_Documents>/databases/faces.db
/// - **Web**: Not supported (sqflite doesn't work on web)
/// - **Desktop**: Platform-specific app data directory
/// 
/// The database file is named: faces.db
/// It contains a table called 'faces' with columns:
/// - id (INTEGER PRIMARY KEY)
/// - employee_id (TEXT)
/// - employee_name (TEXT)
/// - embedding (TEXT - comma-separated list of doubles)
/// - created_at (INTEGER - milliseconds since epoch)
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('faces.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2, // Increment version to trigger migration
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  /// Get the full database path (for debugging/info purposes)
  /// 
  /// Returns the complete file path where the database is stored.
  /// Use this to locate the database file on the device.
  /// 
  /// Example usage:
  /// ```dart
  /// final path = await DatabaseHelper.instance.getDatabasePath();
  /// print('Database location: $path');
  /// ```
  Future<String> getDatabasePath() async {
    final dbPath = await getDatabasesPath();
    return join(dbPath, 'faces.db');
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE faces (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        employee_id TEXT NOT NULL,
        employee_name TEXT NOT NULL,
        embedding TEXT NOT NULL,
        image_path TEXT,
        created_at INTEGER NOT NULL
      )
    ''');
  }

  Future<void> _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Add image_path column to existing database
      await db.execute('ALTER TABLE faces ADD COLUMN image_path TEXT');
    }
  }

  /// Save face embedding for an employee
  Future<int> saveFaceEmbedding({
    required String employeeId,
    required String employeeName,
    required List<double> embedding,
    String? imagePath,
  }) async {
    final db = await database;
    final embeddingStr = embedding.join(',');
    
    return await db.insert(
      'faces',
      {
        'employee_id': employeeId,
        'employee_name': employeeName,
        'embedding': embeddingStr,
        'image_path': imagePath,
        'created_at': DateTime.now().millisecondsSinceEpoch,
      },
    );
  }

  /// Get all face embeddings
  Future<List<Map<String, dynamic>>> getAllFaces() async {
    final db = await database;
    return await db.query('faces');
  }

  /// Get face embedding by employee ID
  Future<Map<String, dynamic>?> getFaceByEmployeeId(String employeeId) async {
    final db = await database;
    final results = await db.query(
      'faces',
      where: 'employee_id = ?',
      whereArgs: [employeeId],
    );
    
    if (results.isEmpty) return null;
    return results.first;
  }

  /// Delete face embedding by employee ID
  /// Returns the image_path before deletion (if exists)
  Future<Map<String, dynamic>?> deleteFaceByEmployeeId(String employeeId) async {
    final db = await database;
    
    // Get the record first to retrieve image_path
    final record = await getFaceByEmployeeId(employeeId);
    
    // Delete the record
    await db.delete(
      'faces',
      where: 'employee_id = ?',
      whereArgs: [employeeId],
    );
    
    return record;
  }

  /// Delete all face embeddings
  Future<int> deleteAllFaces() async {
    final db = await database;
    return await db.delete('faces');
  }

  /// Parse embedding string to List<double>
  static List<double> parseEmbedding(String embeddingStr) {
    return embeddingStr.split(',').map((e) => double.parse(e)).toList();
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

