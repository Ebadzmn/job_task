import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static Database? _db;

  static Future<Database> initDb() async {
    if (_db != null) return _db!;
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, 'list_data.db');

    _db = await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE posts (
            id INTEGER PRIMARY KEY,
            title TEXT,
            body TEXT
          )
        ''');
      },
    );
    return _db!;
  }

  static Future<void> insertPosts(List<dynamic> posts) async {
    final db = await initDb();
    await db.delete('posts');

    Batch batch = db.batch();
    for (var post in posts) {
      batch.insert('posts', {
        'id': post['id'],
        'title': post['title'],
        'body': post['body'],
      });
    }
    await batch.commit(noResult: true);
  }

  static Future<List<Map<String, dynamic>>> getPosts() async {
    final db = await initDb();
    return await db.query('posts');
  }
}
