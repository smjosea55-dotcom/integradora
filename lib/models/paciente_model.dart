class Paciente {
  final int? id;
  final String usuario;
  final String telefono;
  final String contrasena;
  final int edad;
  final String sexo;
  final String tipoSangre;
  final String alergias;
  final String enfermedades;

  Paciente({
    this.id,
    required this.usuario,
    required this.telefono,
    required this.contrasena,
    required this.edad,
    required this.sexo,
    required this.tipoSangre,
    required this.alergias,
    required this.enfermedades,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'usuario': usuario,
      'telefono': telefono,
      'contrasena': contrasena,
      'edad': edad,
      'sexo': sexo,
      'tipo_sangre': tipoSangre,
      'alergias': alergias,
      'enfermedades': enfermedades,
    };
  }
}
