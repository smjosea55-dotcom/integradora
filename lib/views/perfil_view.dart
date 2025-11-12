import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:saludsync/views/editardatos.dart';
import 'package:saludsync/views/historial_view.dart';
import 'package:saludsync/views/home_view.dart';
import 'package:saludsync/views/recordatorios_view.dart';

class PerfilView extends StatefulWidget {
  const PerfilView({super.key});

  @override
  State<PerfilView> createState() => _PerfilViewState();
}

class _PerfilViewState extends State<PerfilView> {
  int _selectedIndex = 3;

  void _Navegar(int index) {
    setState(() {
      _selectedIndex = index;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        switch (index) {
          case 0:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeView()),
            );
          case 1:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HistoriallView()),
            );
            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ListaRecordatoriosView(),
              ),
            );

            break;
          case 3:
            //ya estamos en este partado
            break;
        }
      });
    });
  }

  File? _imagen;
  final ImagePicker _picker = ImagePicker();

  Future<void> _seleccionarImagen() async {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Tomar una foto'),
                onTap: () async {
                  final XFile? foto = await _picker.pickImage(
                    source: ImageSource.camera,
                  );
                  if (foto != null) setState(() => _imagen = File(foto.path));
                  Navigator.pop(context);
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text('Elegir desde galería'),
                onTap: () async {
                  final XFile? imagen = await _picker.pickImage(
                    source: ImageSource.gallery,
                  );
                  if (imagen != null)
                    setState(() => _imagen = File(imagen.path));
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // --- Imagen de perfil ---
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  CircleAvatar(
                    radius: 55,
                    backgroundImage: _imagen != null
                        ? FileImage(_imagen!)
                        : const AssetImage('assets/default_profile.png')
                              as ImageProvider,
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: _seleccionarImagen,
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                        padding: const EdgeInsets.all(5),
                        child: const Icon(
                          Icons.camera_alt,
                          size: 20,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              // Botón Editar
              Align(
                alignment: Alignment.centerRight,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => EditarDatos()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1565C0),
                    minimumSize: const Size(70, 35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Editar',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                ),
              ),
              const SizedBox(height: 5),

              // --- Contenedor de información ---
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    campoTexto('Usuario'),
                    campoTexto(
                      'Número telefónico',
                      icono: Icons.phone,
                      tipo: TextInputType.phone,
                    ),
                    filaDoble([
                      campoTexto(
                        'Edad',
                        anchoFlexible: true,
                        tipo: TextInputType.number,
                      ),
                      campoTexto('Sexo', anchoFlexible: true),
                    ]),
                    campoTexto('Tipo de sangre', anchoFlexible: false),
                    campoTexto('Alergias conocidas', maxLines: 1),
                    campoTexto('Enfermedades crónicas', maxLines: 2),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              // Botón Cerrar sesión
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Cerrar sesión',
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _Navegar,
        backgroundColor: const Color(0xFF005B96),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        showUnselectedLabels: true,
        showSelectedLabels: true,
        items: [
          _buildItem(Icons.home, 'Inicio', 0),
          _buildItem(Icons.history, 'Historial', 1),
          _buildItem(Icons.notifications, 'Recordatorios', 2),
          _buildItem(Icons.person, 'Perfil', 3),
        ],
      ),
    );
  }

  //metodo para que el fondo blanco aparezca si esta activo
  BottomNavigationBarItem _buildItem(IconData icon, String label, int index) {
    final bool isSelected = _selectedIndex == index;
    return BottomNavigationBarItem(
      icon: Container(
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : Colors.transparent,
          shape: BoxShape.circle,
        ),
        padding: const EdgeInsets.all(8),
        child: Icon(
          icon,
          color: isSelected ? Colors.red : Colors.white,
          size: 28,
        ),
      ),
      label: label,
    );
  }

  // --- Widgets reutilizables ---
  Widget campoTexto(
    String label, {
    IconData? icono,
    TextInputType tipo = TextInputType.text,
    int maxLines = 1,
    bool anchoFlexible = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 5),
          TextField(
            keyboardType: tipo,
            maxLines: maxLines,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              suffixIcon: icono != null ? Icon(icono) : null,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget filaDoble(List<Widget> children) {
    return Row(
      children: [
        Expanded(child: children[0]),
        const SizedBox(width: 10),
        Expanded(child: children[1]),
      ],
    );
  }
}
