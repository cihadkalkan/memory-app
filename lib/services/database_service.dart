import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../models/document.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._();
  DatabaseService._();

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    final dir = await getApplicationDocumentsDirectory();
    final dbPath = p.join(dir.path, 'memory_app.db');

    _database = await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE documents (
            id TEXT PRIMARY KEY,
            image_path TEXT NOT NULL,
            ocr_text TEXT NOT NULL,
            created_at TEXT NOT NULL,
            title TEXT,
            document_type TEXT,
            company TEXT,
            amount TEXT,
            document_date TEXT,
            warranty_until TEXT
          )
        ''');
      },
    );

    return _database!;
  }

  Future<void> insertDocument(MemoryDocument document) async {
    final db = await database;
    await db.insert(
      'documents',
      document.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<MemoryDocument>> getDocuments() async {
    final db = await database;
    final rows = await db.query('documents', orderBy: 'created_at DESC');
    return rows.map(MemoryDocument.fromMap).toList();
  }

  Future<List<MemoryDocument>> searchDocuments(String query) async {
    final db = await database;
    final rows = await db.query(
      'documents',
      where: 'ocr_text LIKE ? OR title LIKE ? OR company LIKE ?',
      whereArgs: ['%$query%', '%$query%', '%$query%'],
      orderBy: 'created_at DESC',
    );
    return rows.map(MemoryDocument.fromMap).toList();
  }
}
