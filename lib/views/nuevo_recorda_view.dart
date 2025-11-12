import 'package:flutter/material.dart';

class RecordatorioNuevo extends StatefulWidget {
  const RecordatorioNuevo({super.key});

  @override
  State<RecordatorioNuevo> createState() => _RecordatorioNuevoState();
}

class _RecordatorioNuevoState extends State<RecordatorioNuevo> {
  final _formKey = GlobalKey<FormState>();
  String asunto = '';
  DateTime fecha = DateTime.now();
  TimeOfDay hora = TimeOfDay.now();
  String notas = '';
  String alerta = '30 minutos antes';

  final List<String> opcionesAlerta = [
    '15 minutos antes',
    '30 minutos antes',
    '1 hora antes',
    '2 horas antes',
    '1 día antes',
  ];

  Future<void> elegirFecha() async {
    final nueva = await showDatePicker(
      context: context,
      initialDate: fecha,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (nueva != null) setState(() => fecha = nueva);
  }

  Future<void> elegirHora() async {
    final nueva = await showTimePicker(
      context: context,
      initialTime: hora,
    );
    if (nueva != null) setState(() => hora = nueva);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Text(
                'Nuevo Recordatorio',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Agrega un recordatorio para una próxima cita médica',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              Container(
                decoration: BoxDecoration(
                  color: Color(0xFFE4F3FC),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      etiqueta('Asunto'),
                      campoTexto(onChanged: (v) => asunto = v),
                      const SizedBox(height: 16),
                      etiqueta('Fecha'),
                      campoFecha(),
                      const SizedBox(height: 16),
                      etiqueta('Hora'),
                      campoHora(),
                      const SizedBox(height: 16),
                      etiqueta('Notas extra'),
                      campoTexto(maxLines: 3, onChanged: (v) => notas = v),
                      const SizedBox(height: 16),
                      etiqueta('Recordatorio'),
                      campoDropdown(),
                      const SizedBox(height: 32),
                      botonPrincipal('Guardar', const Color(0xFF005B96), () {
                        if (_formKey.currentState!.validate()) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Recordatorio guardado')),
                          );
                        }
                      }),
                      const SizedBox(height: 12),
                      botonPrincipal('Cancelar', const Color(0xFFE63946), () {
                        Navigator.pop(context);
                      }),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget etiqueta(String texto) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 4),
      child: Text(
        texto,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget campoTexto({int maxLines = 1, required Function(String) onChanged}) {
    return TextFormField(
      onChanged: onChanged,
      maxLines: maxLines,
      validator: (value) => value == null || value.isEmpty ? 'Campo obligatorio' : null,
      decoration: decoracionCampo(),
    );
  }

  Widget campoFecha() {
    return GestureDetector(
      onTap: elegirFecha,
      child: AbsorbPointer(
        child: TextFormField(
          decoration: decoracionCampo(hint: '${fecha.day}/${fecha.month}/${fecha.year}'),
        ),
      ),
    );
  }

  Widget campoHora() {
    return GestureDetector(
      onTap: elegirHora,
      child: AbsorbPointer(
        child: TextFormField(
          decoration: decoracionCampo(hint: hora.format(context)),
        ),
      ),
    );
  }

  Widget campoDropdown() {
    return DropdownButtonFormField<String>(
      value: alerta,
      decoration: decoracionCampo(),
      items: opcionesAlerta.map((opcion) {
        return DropdownMenuItem(value: opcion, child: Text(opcion));
      }).toList(),
      onChanged: (valor) => setState(() => alerta = valor!),
    );
  }

  InputDecoration decoracionCampo({String? hint}) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget botonPrincipal(String texto, Color color, VoidCallback accion) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        padding: const EdgeInsets.symmetric(vertical: 20),
      ),
      onPressed: accion,
      child: Center(
        child: Text(texto, style: const TextStyle(color: Colors.white, fontSize: 18)),
      ),
    );
  }
}