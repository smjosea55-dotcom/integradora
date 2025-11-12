import '../database/database_saludsync.dart';
import '../models/paciente_model.dart';

class PacienteController {
  final DatabaseHelper db = DatabaseHelper.instance;

  Future<bool> registrarPaciente(Paciente paciente) async {
    try {
      int id = await db.insertarPaciente(paciente.toMap());
      return id > 0;
    } catch (e) {
      print(' Error al registrar paciente: $e');
      return false;
    }
  }
}
