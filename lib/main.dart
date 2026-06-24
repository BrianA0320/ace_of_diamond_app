import 'package:flutter/material.dart';
import 'views/portada_view.dart';
import 'views/personajes_view.dart';
import 'views/momentos_view.dart';
import 'views/acerca_de_view.dart';
import 'views/juego_view.dart';
import 'views/contratame_view.dart';

void main() {
  runApp(const AceOfDiamondApp());
}

class AceOfDiamondApp extends StatelessWidget {
  const AceOfDiamondApp({final Key? key}) : super(key: key);

  @override
  Widget build(final BuildContext context) {
    return MaterialApp(
      title: 'Ace of Diamond App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({final Key? key}) : super(key: key);

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedViewIndex = 0;

  // Lista de las 6 vistas requeridas
  final List<Widget> _views = [
    const PortadaView(),
    const PersonajesView(),
    const MomentosView(),
    const AcercaDeView(),
    const JuegoView(),
    const ContratameView(),
  ];

  // Títulos para el AppBar según la vista activa
  final List<String> _titles = [
    'Portada',
    'Personajes',
    'Momentos Épicos',
    'Acerca de la Serie',
    'En mi Vida',
    'Contrátame',
  ];

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedViewIndex]),
        backgroundColor: const Color(0xFF0D47A1), // Azul temático de béisbol
      ),
      body: IndexedStack(
        index: _selectedViewIndex,
        children: _views,
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFF0D47A1),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Ace of Diamond',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Menú de Navegación',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            _buildDrawerItem(Icons.home, 'Portada', 0),
            _buildDrawerItem(Icons.people, 'Personajes', 1),
            _buildDrawerItem(Icons.movie, 'Momentos Épicos', 2),
            _buildDrawerItem(Icons.info, 'Acerca de', 3),
            _buildDrawerItem(Icons.sports_baseball, 'En mi Vida', 4),
            _buildDrawerItem(Icons.contact_mail, 'Contrátame', 5),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(final IconData icon, final String title, final int index) {
    return ListTile(
      leading: Icon(icon, color: _selectedViewIndex == index ? const Color(0xFF0D47A1) : Colors.grey),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: _selectedViewIndex == index ? FontWeight.bold : FontWeight.normal,
          color: _selectedViewIndex == index ? const Color(0xFF0D47A1) : Colors.black87,
        ),
      ),
      selected: _selectedViewIndex == index,
      onTap: () {
        setState(() {
          _selectedViewIndex = index;
        });
        Navigator.pop(context); // Cierra el Drawer
      },
    );
  }
}