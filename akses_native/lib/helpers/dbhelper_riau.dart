import 'package:akses_native/models/daerah.dart';
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class DbHelperRiau {
  static Future<Database> db() async {
    String path = await getDatabasesPath();

    return openDatabase(
      join(path, 'riau.db'),
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE daerah(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nama TEXT,
            pusat TEXT,
            kepalaDaerah TEXT,
            luas TEXT,
            penduduk TEXT,
            kecamatan TEXT,
            kelurahan TEXT,
            desa TEXT,
            website TEXT
          )
        ''');
      },
    );
  }

  static Future<List<Daerah>> getDaerahList() async {
    final dbClient = await db();

    final List<Map<String, dynamic>> maps = await dbClient.query('daerah');

    return List.generate(maps.length, (i) => Daerah.fromMap(maps[i]));
  }

  static Future<int> insert(Daerah daerah) async {
    final dbClient = await db();

    return dbClient.insert(
      'daerah',
      daerah.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  static Future<int> delete(int id) async {
    final dbClient = await db();

    return dbClient.delete('daerah', where: 'id=?', whereArgs: [id]);
  }
}
