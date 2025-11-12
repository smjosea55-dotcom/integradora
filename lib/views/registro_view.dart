import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../controllers/registro_controller.dart';
import 'bienvenida_view.dart';

class RegistroView extends StatefulWidget {
  const RegistroView({super.key});

  @override
  State<RegistroView> createState() => _RegistroViewState();
}

class _RegistroViewState extends State<RegistroView> {
  // Controladores de texto
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _telefonoController = TextEditingController();
  final TextEditingController _contrasenaController = TextEditingController();
  final TextEditingController _confirmarController = TextEditingController();
  final TextEditingController _edadController = TextEditingController();
  final TextEditingController _alergiasController = TextEditingController();
  final TextEditingController _enfermedadesController = TextEditingController();

  final RegistroController _controller = RegistroController();

  // Variables de selección
  String? _sexoSeleccionado;
  String? _selectedBloodType;

  // Imagen
  File? _imageFile;
  final ImagePicker _picker = ImagePicker();

  // --- Seleccionar imagen ---
  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
      ),
      builder: (context) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Tomar una foto'),
              onTap: () async {
                final picked = await _picker.pickImage(
                  source: ImageSource.camera,
                );
                if (picked != null)
                  setState(() => _imageFile = File(picked.path));
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Elegir desde galería'),
              onTap: () async {
                final picked = await _picker.pickImage(
                  source: ImageSource.gallery,
                );
                if (picked != null)
                  setState(() => _imageFile = File(picked.path));
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  // --- Guardar datos con validación ---
  void _registrarUsuario() async {
    if (_usuarioController.text.isEmpty ||
        _telefonoController.text.isEmpty ||
        _contrasenaController.text.isEmpty ||
        _confirmarController.text.isEmpty ||
        _edadController.text.isEmpty ||
        _sexoSeleccionado == null ||
        _selectedBloodType == null ||
        _alergiasController.text.isEmpty ||
        _enfermedadesController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor, completa todos los campos.")),
      );
      return;
    }

    if (_contrasenaController.text != _confirmarController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Las contraseñas no coinciden.")),
      );
      return;
    }

    final data = {
      'usuario': _usuarioController.text.trim(),
      'telefono': _telefonoController.text.trim(),
      'contrasena': _contrasenaController.text.trim(),
      'edad': int.tryParse(_edadController.text) ?? 0,
      'sexo': _sexoSeleccionado ?? '',
      'tipo_sangre': _selectedBloodType ?? '',
      'alergias': _alergiasController.text.trim(),
      'enfermedades': _enfermedadesController.text.trim(),
    };

    int id = await _controller.registrarUsuario(data);
    if (id > 0) {
      _mostrarDialogoExito();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Error al guardar los datos.")),
      );
    }
  }

  // --- Diálogo de éxito ---
  void _mostrarDialogoExito() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          contentPadding: const EdgeInsets.all(20),
          titlePadding: const EdgeInsets.all(0),
          title: Container(
            decoration: const BoxDecoration(
              color: Color(0xFF3FA9F5),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(""),
                IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 18),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Registro completado exitosamente.",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF004B8D),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const BienvenidaView()),
                    );
                  },
                  child: const Text(
                    "Aceptar",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --- Interfaz ---
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE7F4FD),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: _pickImage,
                      child: CircleAvatar(
                        radius: 65,
                        backgroundColor: Colors.white,
                        backgroundImage: _imageFile != null
                            ? FileImage(_imageFile!)
                            : null,
                        child: _imageFile == null
                            ? const Icon(
                                Icons.camera_alt_outlined,
                                size: 38,
                                color: Colors.black87,
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Registro",
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),
              _seccionDatosPrincipales(),
              const SizedBox(height: 25),

              const Text(
                "Datos personales",
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              _seccionDatosPersonales(),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _registrarUsuario,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF003366),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Registrarse",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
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

  // ---- Secciones auxiliares (mismo diseño) ----
  Widget _seccionDatosPrincipales() => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: const Color(0xFFD7ECFA),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      children: [
        _label("Usuario"),
        _buildTextField(
          controller: _usuarioController,
          icon: Icons.person_outline,
        ),
        _label("Número telefónico"),
        _buildTextField(
          controller: _telefonoController,
          icon: Icons.phone_outlined,
          keyboard: TextInputType.phone,
        ),
        _label("Contraseña"),
        _buildTextField(
          controller: _contrasenaController,
          icon: Icons.lock_outline,
          obscure: true,
        ),
        _label("Confirmar contraseña"),
        _buildTextField(
          controller: _confirmarController,
          icon: Icons.lock_outline,
          obscure: true,
        ),
      ],
    ),
  );

  Widget _seccionDatosPersonales() => Container(
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(
      color: const Color(0xFFD7ECFA),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label("Edad"),
                  _buildTextField(
                    controller: _edadController,
                    icon: Icons.cake_outlined,
                    keyboard: TextInputType.number,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label("Sexo"),
                  DropdownButtonFormField<String>(
                    value: _sexoSeleccionado,
                    decoration: _dropdownDecoration(),
                    items: const [
                      DropdownMenuItem(
                        value: "Masculino",
                        child: Text("Masculino"),
                      ),
                      DropdownMenuItem(
                        value: "Femenino",
                        child: Text("Femenino"),
                      ),
                      DropdownMenuItem(value: "Otro", child: Text("Otro")),
                    ],
                    onChanged: (value) =>
                        setState(() => _sexoSeleccionado = value),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const Icon(Icons.bloodtype_outlined, color: Colors.red, size: 20),
            const SizedBox(width: 8),
            const Text(
              "Tipo de sangre:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: DropdownButtonFormField<String>(
                value: _selectedBloodType,
                decoration: _dropdownDecoration(),
                items: const [
                  DropdownMenuItem(value: "A+", child: Text("A+")),
                  DropdownMenuItem(value: "A-", child: Text("A-")),
                  DropdownMenuItem(value: "B+", child: Text("B+")),
                  DropdownMenuItem(value: "B-", child: Text("B-")),
                  DropdownMenuItem(value: "AB+", child: Text("AB+")),
                  DropdownMenuItem(value: "AB-", child: Text("AB-")),
                  DropdownMenuItem(value: "O+", child: Text("O+")),
                  DropdownMenuItem(value: "O-", child: Text("O-")),
                ],
                onChanged: (value) =>
                    setState(() => _selectedBloodType = value),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _label("Alergias"),
        _buildTextField(
          controller: _alergiasController,
          icon: Icons.medical_information_outlined,
        ),
        _label("Enfermedades crónicas"),
        _buildTextField(
          controller: _enfermedadesController,
          icon: Icons.local_hospital_outlined,
        ),
      ],
    ),
  );

  Widget _buildTextField({
    required TextEditingController controller,
    required IconData icon,
    bool obscure = false,
    TextInputType keyboard = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboard,
      decoration: InputDecoration(
        suffixIcon: Icon(icon),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(top: 10, bottom: 8),
    child: Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 16,
          color: Colors.black87,
        ),
      ),
    ),
  );

  InputDecoration _dropdownDecoration() => InputDecoration(
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide.none,
    ),
  );
}
