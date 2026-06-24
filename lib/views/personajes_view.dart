import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class PersonajesView extends StatelessWidget {
  const PersonajesView({final Key? key}) : super(key: key);

  @override
  Widget build(final BuildContext context) {
    // Lista con los datos de los personajes principales
    final List<Map<String, String>> personajes = [
      {
        'nombre': 'Eijun Sawamura',
        'rol': 'Lanzador (Pitcher) - Zurdo',
        'imagen': 'assets/images/sawamura.jpg',
        'descripcion': 'El alegre e hiperactivo protagonista. Es un lanzador zurdo cuyos lanzamientos tienen un movimiento natural errático e impredecible, lo que confunde por completo a los bateadores.',
      },
      {
        'nombre': 'Satoru Furuya',
        'rol': 'Lanzador (Pitcher) - Derecho',
        'imagen': 'assets/images/furuya.jpg',
        'descripcion': 'El eterno rival de Sawamura en Seidou. Es un lanzador de poder capaz de tirar rectas de humo que superan las 95 mph, además de tener un gran talento como bateador de largo metraje.',
      },
      {
        'nombre': 'Kazuya Miyuki',
        'rol': 'Receptor (Catcher) y Capitán',
        'imagen': 'assets/images/miyuki.jpg',
        'descripcion': 'El brillante receptor titular y cerebro estratégico del equipo. Es famoso por su habilidad para guiar a los lanzadores, su astucia táctica y su bateo oportuno en momentos de presión.',
      },
    ];

    return Scaffold(
      body: Center(
        child: CarouselSlider.builder(
          itemCount: personajes.length,
          options: CarouselOptions(
            height: 500.0,
            enlargeCenterPage: true,
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            viewportFraction: 0.85,
          ),
          itemBuilder: (context, index, realIndex) {
            final personaje = personajes[index];
            return Card(
              elevation: 6,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Imagen del Personaje
                  Expanded(
                    flex: 3,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                      child: Image.asset(
                        personaje['imagen']!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: const Color(0xFF0D47A1),
                            child: const Icon(Icons.sports_baseball, size: 80, color: Colors.white),
                          );
                        },
                      ),
                    ),
                  ),
                  // Detalles del Personaje
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              personaje['nombre']!,
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF0D47A1),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              personaje['rol']!,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.amber,
                              ),
                            ),
                            const Divider(height: 20),
                            Text(
                              personaje['descripcion']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}