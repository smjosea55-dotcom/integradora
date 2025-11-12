import '../database/database_saludsync.dart';

class AuthController {
  final DatabaseHelper db = DatabaseHelper.instance;

  Future<bool> login(String usuario, String contrasena) async {
    final user = await db.verificarLogin(usuario, contrasena);
    return user != null;
  }
}
