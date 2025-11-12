import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  // Singleton
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();

  // Configuración
  static const _dbName = 'saludsync.db';
  static const _dbVersion = 2;
  
  // Tablas
  static const tablePacientes = 'pacientes';
  static const tableRecordatorios = 'recordatorios';

  // Inicializar DB
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _dbName);
    return await openDatabase(path, version: _dbVersion, onCreate: _onCreate);
  }

  Future<void> _onCreate(Database db, int version) async {
    // Tabla de Pacientes
    await db.execute('''
      CREATE TABLE $tablePacientes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        usuario TEXT NOT NULL,
        telefono TEXT NOT NULL,
        contrasena TEXT NOT NULL,
        edad INTEGER,
        sexo TEXT,
        tipo_sangre TEXT,
        alergias TEXT,
        enfermedades TEXT
      )
    ''');

    // Tabla de Recordatorios
    await db.execute('''
      CREATE TABLE $tableRecordatorios (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        asunto TEXT NOT NULL,
        fecha TEXT NOT NULL,
        hora TEXT NOT NULL,
        notas_extra TEXT
      )
    ''');
  }
  //pacientes

  Future<int> insertarPaciente(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert(tablePacientes, row);
  }

  Future<Map<String, dynamic>?> verificarLogin(
    String usuario,
    String contrasena,
  ) async {
    final db = await instance.database;
    final result = await db.query(
      tablePacientes,
      where: 'usuario = ? AND contrasena = ?',
      whereArgs: [usuario, contrasena],
    );
    return result.isNotEmpty ? result.first : null;
  }

  Future<List<Map<String, dynamic>>> obtenerPacientes() async {
    final db = await instance.database;
    return await db.query(tablePacientes);
  }

  //recordatorios

  Future<int> insertarRecordatorio(Map<String, dynamic> row) async {
    final db = await instance.database;
    return await db.insert(tableRecordatorios, row);
  }

  Future<List<Map<String, dynamic>>> obtenerRecordatoriosPorFecha(
    String fecha,
  ) async {
    final db = await instance.database;
    return await db.query(
      tableRecordatorios,
      where: 'fecha = ?',
      whereArgs: [fecha],
      orderBy: 'hora ASC',
    );
  }

  Future<List<Map<String, dynamic>>> obtenerTodosRecordatorios() async {
    final db = await instance.database;
    return await db.query(tableRecordatorios, orderBy: 'fecha ASC');
  }

  Future<int> eliminarRecordatorio(int id) async {
    final db = await instance.database;
    return await db.delete(
      tableRecordatorios,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // cerrar base de datos

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
