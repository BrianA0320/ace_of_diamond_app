import 'package:flutter/material.dart';

class ContratameView extends StatelessWidget {
  const ContratameView({final Key? key}) : super(key: key);

  @override
  Widget build(final BuildContext context) {
    // Lista de tus habilidades reales de desarrollo y operaciones
    final List<Map<String, dynamic>> habilidades = [
      {'nombre': 'Flutter & Dart', 'icono': Icons.phone_android, 'color': Colors.blue},
      {'nombre': 'Docker', 'icono': Icons.layers, 'color': Colors.cyan},
      {'nombre': 'Ansible & DevOps', 'icono': Icons.terminal, 'color': Colors.red},
      {'nombre': 'Git Flow', 'icono': Icons.alt_route, 'color': Colors.orange},
      {'nombre': 'Full-Stack Dev', 'icono': Icons.code, 'color': Colors.green},
    ];

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            // Avatar Circular con tu Foto de Perfil
            Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF0D47A1), width: 3),
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/foto.png',
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      width: 120,
                      height: 120,
                      color: Colors.grey[300],
                      child: const Icon(Icons.person, size: 60, color: Colors.grey),
                    );
                  },
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Nombre y Rol Principal
            const Text(
              'Brian Ariel Santiago Martínez',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
            ),
            const SizedBox(height: 4),
            const Text(
              'Programming & DevOps Student',
              style: TextStyle(fontSize: 16, color: Colors.grey, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 25),

            // Sección de Habilidades Técnicas
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Habilidades Destacadas',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8.0,
              runSpacing: 8.0,
              alignment: WrapAlignment.start,
              children: habilidades.map((hab) {
                return Chip(
                  avatar: Icon(hab['icono'] as IconData, color: Colors.white, size: 18),
                  label: Text(
                    hab['nombre'] as String,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: hab['color'] as Color,
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),

            // Sección de Datos de Contacto
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Información de Contacto',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF0D47A1)),
              ),
            ),
            const SizedBox(height: 10),
            _buildContactCard(Icons.email, 'Correo Electrónico', 'brayansantiagomartinez0311@gmail.com'),
            _buildContactCard(Icons.phone, 'Teléfono / WhatsApp', '809-498-6352'),
            _buildContactCard(Icons.link, 'GitHub', 'https://github.com/BrianA0320/ProyectoFInal'),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para las tarjetas de contacto
  Widget _buildContactCard(final IconData icon, final String title, final String value) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF0D47A1).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: const Color(0xFF0D47A1)),
        ),
        title: Text(title, style: const TextStyle(fontSize: 13, color: Colors.grey, fontWeight: FontWeight.bold)),
        subtitle: Text(value, style: const TextStyle(fontSize: 15, color: Colors.black87, fontWeight: FontWeight.w500)),
      ),
    );
  }
}