class Recordatorio {
  final int? id;
  final String asunto;
  final String fecha;
  final String hora;
  final String notasExtra;

  Recordatorio({
    this.id,
    required this.asunto,
    required this.fecha,
    required this.hora,
    required this.notasExtra,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'asunto': asunto,
      'fecha': fecha,
      'hora': hora,
      'notas_extra': notasExtra,
    };
  }

  factory Recordatorio.fromMap(Map<String, dynamic> map) {
    return Recordatorio(
      id: map['id'],
      asunto: map['asunto'],
      fecha: map['fecha'],
      hora: map['hora'],
      notasExtra: map['notas_extra'],
    );
  }
}
