import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/producto.dart';

class DatabaseHelper {
  DatabaseHelper._();

  static final DatabaseHelper instancia = DatabaseHelper._();
  static Database? _database;

  Future<Database> get database async {
    _database ??= await _abrirDatabase();
    return _database!;
  }

  Future<Database> _abrirDatabase() async {
    final ruta = await getDatabasesPath();
    final rutaCompleta = join(ruta, 'inventario.db');

    return openDatabase(
      rutaCompleta,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE productos (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nombre TEXT NOT NULL,
            descripcion TEXT,
            precio REAL NOT NULL CHECK (precio >= 0),
            cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
          )
        ''');
      },
    );
  }

  Future<int> insertarProducto(Producto producto) async {
    final db = await database;
    return db.insert(
      'productos',
      producto.toMap(),
      conflictAlgorithm: ConflictAlgorithm.abort,
    );
  }

  Future<List<Producto>> obtenerProductos() async {
    final db = await database;
    final registros = await db.query(
      'productos',
      orderBy: 'nombre COLLATE NOCASE ASC',
    );
    return registros.map(Producto.fromMap).toList();
  }

  Future<int> actualizarProducto(Producto producto) async {
    final db = await database;
    return db.update(
      'productos',
      producto.toMap(),
      where: 'id = ?',
      whereArgs: [producto.id],
    );
  }

  Future<int> eliminarProducto(int id) async {
    final db = await database;
    return db.delete('productos', where: 'id = ?', whereArgs: [id]);
  }
}
