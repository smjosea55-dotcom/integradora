import 'package:flutter/material.dart';

class EditarDatos extends StatefulWidget {
  const EditarDatos({super.key});

  @override
  State<EditarDatos> createState() => _EditarDatosState();
}

class _EditarDatosState extends State<EditarDatos> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController usuarioController = TextEditingController();
  final TextEditingController telefonoController = TextEditingController();
  final TextEditingController edadController = TextEditingController();
  final TextEditingController sexoController = TextEditingController();
  final TextEditingController tipoSangreController = TextEditingController();
  final TextEditingController alergiasController = TextEditingController();
  final TextEditingController enfermedadesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_circle_left, color: Color(0xFF1565C0), size: 35),
        ),
        title: const Text(
          'Editar datos',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _crearCampo('Usuario', usuarioController),
                    const SizedBox(height: 10),
                    _crearCampo('Número telefónico', telefonoController,
                        tipo: TextInputType.phone),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          flex: 2,
                          child: _crearCampo('Edad', edadController,
                              tipo: TextInputType.number),
                        ),
                        const SizedBox(width: 10),
                        const Icon(Icons.phone, color: Colors.black54),
                      ],
                    ),
                    const SizedBox(height: 10),
                    _crearCampo('Sexo', sexoController),
                    const SizedBox(height: 10),
                    _crearCampo('Tipo de sangre', tipoSangreController),
                    const SizedBox(height: 10),
                    _crearCampo('Alergias conocidas', alergiasController, lineas: 2),
                    const SizedBox(height: 10),
                    _crearCampo('Enfermedades crónicas', enfermedadesController, lineas: 2),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Datos guardados correctamente')),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D47A1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Guardar',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD32F2F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Cancelar',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _crearCampo(String etiqueta, TextEditingController controlador,
      {TextInputType tipo = TextInputType.text, int lineas = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          etiqueta,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 5),
        TextFormField(
          controller: controlador,
          keyboardType: tipo,
          maxLines: lineas,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
          validator: (valor) {
            if (valor == null || valor.isEmpty) {
              return 'Campo requerido';
            }
            return null;
          },
        ),
      ],
    );
  }
}
