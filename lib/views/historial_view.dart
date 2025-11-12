import 'package:flutter/material.dart';
import 'package:saludsync/views/home_view.dart';
import 'package:saludsync/views/perfil_view.dart';
import 'package:saludsync/views/recordatorios_view.dart';

class HistoriallView extends StatefulWidget {
  const HistoriallView({super.key});

  @override
  State<HistoriallView> createState() => _HistoriallViewState();
}

class _HistoriallViewState extends State<HistoriallView> {
  int _selectedIndex = 1;

  void _Navegar(int index) {
    setState(() {
      _selectedIndex = index;
      // Aquí puedes agregar navegación si lo deseas
      WidgetsBinding.instance.addPostFrameCallback((_) {
        switch (index) {
          case 0:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const HomeView()),
            );
          case 1:
            //ya estamos en el historial
            break;
          case 2:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ListaRecordatoriosView()),
            );
            break;
          case 3:
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const PerfilView()),
            );
            break;
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fila de encabezado con flecha y título
              Row(
                children: [
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Historial Medico',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Campo de búsqueda
              TextField(
                decoration: InputDecoration(
                  hintText: 'Asunto...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  filled: true,
                  fillColor: Colors.grey[200],
                ),
              ),
              const SizedBox(height: 20),

              // Lista de registros (diseño visual)
              Expanded(
                child: ListView.builder(
                  itemCount: 3, // cantidad de tarjetas de ejemplo
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.pink[50],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Asunto:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Fecha:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Hora:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Notas extra:',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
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
}
