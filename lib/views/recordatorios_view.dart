import 'package:flutter/material.dart';
import 'package:saludsync/views/historial_view.dart';
import 'package:saludsync/views/home_view.dart';
import 'package:saludsync/views/nuevo_recorda_view.dart';
import 'package:saludsync/views/perfil_view.dart';

class ListaRecordatoriosView extends StatefulWidget {
  const ListaRecordatoriosView({Key? key}) : super(key: key);

  @override
  State<ListaRecordatoriosView> createState() =>
      _ListaRecordatoriosScreenState();
}

class _ListaRecordatoriosScreenState extends State<ListaRecordatoriosView> {
  int _selectedIndex = 2;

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
            //aqui ya tenemos el historial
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
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Lista de recordatorios',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              'Aquí puedes ver todos tus recordatorios que has agregado',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RecordatorioNuevo(),
                    ),
                  );
                },
                label: const Text('Agregar'),
                icon: const Icon(Icons.add),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF005B96),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  textStyle: const TextStyle(fontSize: 18),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Expanded(
              child: Center(
                child: Text(
                  'Parece que no tienes recordatorios,\npulsa el botón azul para agregar un recordatorio',
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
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
}
