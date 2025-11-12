import '../database/database_saludsync.dart';

class RegistroController {
  Future<int> registrarUsuario(Map<String, dynamic> data) async {
    final db = DatabaseHelper.instance;
    return await db.insertarPaciente(data);
  }
}
